import 'dart:io';
import 'dart:math' as math;
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'package:openai_dart/openai_dart.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

import '../config/app_config.dart';

import '../data/vector/document.dart';
import '../data/vector/chunk.dart';
import '../data/vector/objectbox_store.dart';

class DocumentService {
  final ObjectBox _objectBox;
  final _storage = const FlutterSecureStorage();
  final _textRecognizer = TextRecognizer();
  final _imagePicker = ImagePicker();

  DocumentService(this._objectBox);

  /// Pick and upload a document (PDF or text file)
  Future<Document?> pickAndUploadDocument() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'txt', 'md'],
      allowMultiple: false,
    );

    if (result == null || result.files.isEmpty) return null;

    final file = result.files.first;
    if (file.path == null) return null;

    return await _uploadDocument(File(file.path!), file.name);
  }

  /// Upload a document file to app storage
  Future<Document> _uploadDocument(File sourceFile, String originalName) async {
    final appDir = await getApplicationDocumentsDirectory();
    final docsDir = Directory(path.join(appDir.path, 'documents'));
    if (!await docsDir.exists()) {
      await docsDir.create(recursive: true);
    }

    // Generate unique filename
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final extension = path.extension(originalName);
    final fileName =
        '${timestamp}_${path.basenameWithoutExtension(originalName)}$extension';
    final targetPath = path.join(docsDir.path, fileName);

    // Copy file to app storage
    final targetFile = await sourceFile.copy(targetPath);
    final stats = await targetFile.stat();

    // Create document record
    final document = Document(
      title: originalName,
      filePath: targetPath,
      mimeType: _getMimeType(extension),
      fileSizeBytes: stats.size,
      uploadedAt: DateTime.now(),
    );

    // Save to ObjectBox
    _objectBox.documents.put(document);
    return document;
  }

  /// Process a document: extract text and create embeddings
  /// Uses hybrid approach:
  /// - PDFs: Syncfusion Flutter PDF for direct text extraction
  /// - Images: Google ML Kit OCR for text recognition
  /// - Text files: Direct file reading
  Future<void> processDocument(Document document) async {
    try {
      String extractedText;

      if (document.mimeType == 'application/pdf') {
        // Use Syncfusion PDF for direct text extraction from PDFs
        extractedText = await _extractTextFromPdf(document.filePath);
      } else if (document.mimeType.startsWith('image/')) {
        // Use OCR for image-based documents (handled separately in _processImageWithOCR)
        throw UnsupportedError(
          'Image processing should use _processImageWithOCR method',
        );
      } else {
        // Direct text file reading for .txt, .md files
        extractedText = await _extractTextFromTextFile(document.filePath);
      }

      // Update document with extracted text
      document.extractedText = extractedText;
      document.processedAt = DateTime.now();

      // Create chunks and embeddings
      final chunks = _createTextChunks(extractedText, document.id.toString());
      int chunkCount = 0;

      for (final chunkText in chunks) {
        final embedding = await _generateEmbedding(chunkText);
        if (embedding != null) {
          final chunk = RagChunk(
            docId: document.id.toString(),
            text: chunkText,
            embedding: embedding,
          );
          _objectBox.ragChunks.put(chunk);
          chunkCount++;
        }
      }

      document.chunkCount = chunkCount;
      document.isProcessed = true;
      _objectBox.documents.put(document);
    } catch (e) {
      print('Error processing document: $e');
      rethrow;
    }
  }

  /// Extract text from PDF using Syncfusion PDF library
  Future<String> _extractTextFromPdf(String filePath) async {
    try {
      // Load PDF document from file
      final bytes = await File(filePath).readAsBytes();
      final document = PdfDocument(inputBytes: bytes);

      // Extract text from all pages
      final extractedText = PdfTextExtractor(document).extractText();

      // Dispose document to free memory
      document.dispose();

      // Return extracted text or fallback message
      if (extractedText.isNotEmpty) {
        return extractedText.trim();
      } else {
        final fileName = path.basename(filePath);
        return 'PDF Document: $fileName\n\n[No extractable text found in PDF - document may be image-based or encrypted]';
      }
    } catch (e) {
      print('Error extracting text from PDF: $e');
      // Fallback to filename with error info
      final fileName = path.basename(filePath);
      return 'PDF Document: $fileName\n\n[Text extraction failed: ${e.toString()}]';
    }
  }

  /// Extract text from text file
  Future<String> _extractTextFromTextFile(String filePath) async {
    final file = File(filePath);
    return await file.readAsString();
  }

  /// Create text chunks for embedding with proper overlap handling
  List<String> _createTextChunks(String text, String docId) {
    const chunkSize = 1000; // characters
    const overlap = 200; // character overlap between chunks

    final chunks = <String>[];

    // Clean and normalize the text
    final cleanText = text.trim().replaceAll(RegExp(r'\s+'), ' ');

    if (cleanText.length <= chunkSize) {
      // If text is smaller than chunk size, return as single chunk
      chunks.add(cleanText);
      return chunks;
    }

    int start = 0;

    while (start < cleanText.length) {
      int end = start + chunkSize;

      // If this is not the last chunk, try to break at word boundary
      if (end < cleanText.length) {
        // Look for the last space within the chunk to avoid breaking words
        int lastSpace = cleanText.lastIndexOf(' ', end);
        if (lastSpace > start + (chunkSize * 0.5)) {
          // Only use word boundary if it's not too far back (at least 50% of chunk size)
          end = lastSpace;
        }
      } else {
        // Last chunk - take everything remaining
        end = cleanText.length;
      }

      final chunk = cleanText.substring(start, end).trim();
      if (chunk.isNotEmpty) {
        chunks.add(chunk);
      }

      // Move start position with overlap consideration
      if (end >= cleanText.length) break;

      // Calculate next start position with overlap
      start = end - overlap;
      if (start < 0) start = 0;
    }

    return chunks.where((chunk) => chunk.trim().isNotEmpty).toList();
  }

  /// Generate embedding using OpenAI
  Future<List<double>?> _generateEmbedding(String text) async {
    try {
      final apiKey = await _storage.read(key: 'openai_api_key');
      if (apiKey == null || apiKey.isEmpty) {
        throw Exception('OpenAI API key not configured');
      }

      final client = OpenAIClient(apiKey: apiKey);

      final embedding = await client.createEmbedding(
        request: CreateEmbeddingRequest(
          model: EmbeddingModel.modelId('text-embedding-3-small'),
          input: EmbeddingInput.string(text),
        ),
      );

      return embedding.data.first.embeddingVector;
    } catch (e) {
      print('Error generating embedding: $e');
      return null;
    }
  }

  /// Get all documents
  List<Document> getAllDocuments() {
    return _objectBox.documents.getAll();
  }

  /// Delete a document and its chunks
  Future<void> deleteDocument(Document document) async {
    // Delete associated chunks - simplified approach
    final allChunks = _objectBox.ragChunks.getAll();
    final chunksToDelete = allChunks
        .where((chunk) => chunk.docId == document.id.toString())
        .toList();

    for (final chunk in chunksToDelete) {
      _objectBox.ragChunks.remove(chunk.id);
    }

    // Delete document file
    final file = File(document.filePath);
    if (await file.exists()) {
      await file.delete();
    }

    // Delete document record
    _objectBox.documents.remove(document.id);
  }

  /// Search documents using vector similarity
  Future<List<RagChunk>> searchDocuments(String query, {int limit = 5}) async {
    final queryEmbedding = await _generateEmbedding(query);
    if (queryEmbedding == null) return [];

    // For now, return all chunks and do simple similarity in Dart
    // TODO: Use ObjectBox vector search when available
    final allChunks = _objectBox.ragChunks.getAll();

    // Calculate cosine similarity
    final similarities = allChunks.map((chunk) {
      final similarity = _cosineSimilarity(queryEmbedding, chunk.embedding);
      return MapEntry(chunk, similarity);
    }).toList();

    // Sort by similarity and return top results
    similarities.sort((a, b) => b.value.compareTo(a.value));
    return similarities.take(limit).map((e) => e.key).toList();
  }

  /// Calculate cosine similarity between two vectors
  double _cosineSimilarity(List<double> a, List<double> b) {
    if (a.length != b.length) return 0.0;

    double dotProduct = 0.0;
    double normA = 0.0;
    double normB = 0.0;

    for (int i = 0; i < a.length; i++) {
      dotProduct += a[i] * b[i];
      normA += a[i] * a[i];
      normB += b[i] * b[i];
    }

    if (normA == 0.0 || normB == 0.0) return 0.0;
    return dotProduct / (math.sqrt(normA) * math.sqrt(normB));
  }

  /// Dispose resources
  void dispose() {
    _textRecognizer.close();
  }

  String _getMimeType(String extension) {
    switch (extension.toLowerCase()) {
      case '.pdf':
        return 'application/pdf';
      case '.txt':
        return 'text/plain';
      case '.md':
        return 'text/markdown';
      default:
        return 'application/octet-stream';
    }
  }

  /// Pick and process image from camera
  Future<Document?> pickImageFromCamera() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
      );

      if (image == null) return null;

      return await _processImageFile(File(image.path));
    } catch (e) {
      print('Error picking image from camera: $e');
      return null;
    }
  }

  /// Pick and process image from gallery
  Future<Document?> pickImageFromGallery() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (image == null) return null;

      return await _processImageFile(File(image.path));
    } catch (e) {
      print('Error picking image from gallery: $e');
      return null;
    }
  }

  /// Pick multiple images from gallery
  Future<List<Document>> pickMultipleImagesFromGallery() async {
    try {
      final List<XFile> images = await _imagePicker.pickMultiImage(
        imageQuality: 85,
      );

      final documents = <Document>[];

      for (final image in images) {
        final document = await _processImageFile(File(image.path));
        if (document != null) {
          documents.add(document);
        }
      }

      return documents;
    } catch (e) {
      print('Error picking multiple images: $e');
      return [];
    }
  }

  /// Process an image file and extract text using OCR
  Future<Document?> _processImageFile(File imageFile) async {
    try {
      // Create document entry
      final fileName = path.basename(imageFile.path);
      final fileSize = await imageFile.length();

      // Copy image to app documents directory
      final appDir = await getApplicationDocumentsDirectory();
      final documentsDir = Directory('${appDir.path}/documents');
      if (!await documentsDir.exists()) {
        await documentsDir.create(recursive: true);
      }

      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final newFileName = '${timestamp}_$fileName';
      final newPath = '${documentsDir.path}/$newFileName';
      final copiedFile = await imageFile.copy(newPath);

      // Create document record
      final document = Document(
        title: fileName,
        filePath: newPath,
        mimeType: _getMimeTypeFromExtension(fileName),
        fileSizeBytes: fileSize,
        uploadedAt: DateTime.now(),
      );

      // Save document to get ID
      final documentId = _objectBox.documents.put(document);
      document.id = documentId;

      // Process image with OCR
      await _processImageWithOCR(document, copiedFile);

      return document;
    } catch (e) {
      print('Error processing image file: $e');
      return null;
    }
  }

  /// Extract text from image using OCR
  Future<void> _processImageWithOCR(Document document, File imageFile) async {
    try {
      final inputImage = InputImage.fromFile(imageFile);
      final recognizedText = await _textRecognizer.processImage(inputImage);

      if (recognizedText.text.isNotEmpty) {
        document.extractedText = recognizedText.text;

        // Create text chunks for vector storage
        final chunks = _createTextChunks(
          recognizedText.text,
          document.id.toString(),
        );
        document.chunkCount = chunks.length;

        // Generate embeddings and store chunks
        for (int i = 0; i < chunks.length; i++) {
          final embedding = await _generateEmbedding(chunks[i]);
          if (embedding != null) {
            final chunk = RagChunk(
              docId: document.id.toString(),
              text: chunks[i],
              embedding: embedding,
            );
            _objectBox.ragChunks.put(chunk);
          }
        }
      }

      document.processedAt = DateTime.now();
      document.isProcessed = true;
      _objectBox.documents.put(document);
    } catch (e) {
      print('Error processing image with OCR: $e');
      rethrow;
    }
  }

  /// Get MIME type from file extension for images
  String _getMimeTypeFromExtension(String fileName) {
    final extension = path.extension(fileName).toLowerCase();
    switch (extension) {
      case '.jpg':
      case '.jpeg':
        return 'image/jpeg';
      case '.png':
        return 'image/png';
      case '.gif':
        return 'image/gif';
      case '.bmp':
        return 'image/bmp';
      case '.webp':
        return 'image/webp';
      case '.tiff':
      case '.tif':
        return 'image/tiff';
      default:
        return 'image/jpeg'; // Default fallback
    }
  }

  /// Generate AI notes for a document based on its content and metadata
  Future<String?> generateAINotesForDocument(Document document) async {
    try {
      final apiKey = await _storage.read(key: 'openai_api_key');
      if (apiKey == null) {
        print('OpenAI API key not found');
        return null;
      }

      final client = OpenAIClient(apiKey: apiKey);

      // Create context for AI analysis
      final context = StringBuffer();
      context.writeln('Document: ${document.title}');
      context.writeln('File type: ${document.mimeType}');
      context.writeln('Upload date: ${document.uploadedAt.toIso8601String()}');
      context.writeln('File size: ${document.fileSizeBytes} bytes');

      if (document.extractedText != null &&
          document.extractedText!.isNotEmpty) {
        context.writeln('Extracted text content:');
        // Limit text to first 2000 characters to avoid token limits
        final textPreview = document.extractedText!.length > 2000
            ? '${document.extractedText!.substring(0, 2000)}...'
            : document.extractedText!;
        context.writeln(textPreview);
      }

      final prompt =
          '''
Analyze this health document and generate helpful contextual notes. Focus on:

1. Document type and purpose (medical record, research paper, prescription, etc.)
2. Key dates mentioned or inferred
3. Important health information or metrics
4. Missing context that might be useful to add
5. Relevance to health tracking and optimization

Document information:
${context.toString()}

Generate concise, helpful notes (2-3 sentences) that would help the user understand and contextualize this document in their health journey. If dates are missing, suggest what date information might be useful to add.
''';

      final completion = await client.createChatCompletion(
        request: CreateChatCompletionRequest(
          model: ChatCompletionModel.modelId('gpt-4o-mini'),
          messages: [
            ChatCompletionMessage.user(
              content: ChatCompletionUserMessageContent.string(prompt),
            ),
          ],
          maxCompletionTokens: 200,
          temperature: 0.7,
        ),
      );

      return completion.choices.first.message.content?.trim();
    } catch (e) {
      print('Error generating AI notes: $e');
      return null;
    }
  }

  /// Update document notes
  Future<void> updateDocumentNotes(Document document, String notes) async {
    try {
      document.notes = notes;
      _objectBox.documents.put(document);
    } catch (e) {
      print('Error updating document notes: $e');
      rethrow;
    }
  }

  /// Get user-friendly display name for a document
  String getDisplayName(Document document) {
    // Extract the original filename from the stored title
    final title = document.title;

    // If title already starts with "Filename:", return as is
    if (title.toLowerCase().startsWith('filename:')) {
      return title;
    }

    // Otherwise, prepend "Filename:" for better user experience
    return 'Filename: $title';
  }

  /// Get document with notes
  Document? getDocumentWithNotes(int documentId) {
    try {
      return _objectBox.documents.get(documentId);
    } catch (e) {
      print('Error getting document: $e');
      return null;
    }
  }
}
