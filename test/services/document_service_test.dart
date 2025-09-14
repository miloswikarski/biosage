import 'dart:io';
import 'dart:ui';
import 'package:flutter_test/flutter_test.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

void main() {
  group('PDF Text Extraction Tests', () {
    setUpAll(() {
      // Initialize Flutter bindings for testing
      TestWidgetsFlutterBinding.ensureInitialized();
    });

    test('should create a simple PDF and extract text', () async {
      // Create a simple PDF document for testing
      final document = PdfDocument();
      final page = document.pages.add();

      // Add some test text
      const testText =
          'This is a test PDF document for text extraction.\n'
          'It contains multiple lines of text.\n'
          'Health data: Blood pressure 120/80 mmHg\n'
          'Date: 2024-01-15\n'
          'Patient: John Doe';

      page.graphics.drawString(
        testText,
        PdfStandardFont(PdfFontFamily.helvetica, 12),
        bounds: const Rect.fromLTWH(0, 0, 500, 200),
      );

      // Save PDF to bytes
      final pdfBytes = await document.save();
      document.dispose();

      // Create a temporary file
      final tempDir = Directory.systemTemp;
      final tempFile = File('${tempDir.path}/test_document.pdf');
      await tempFile.writeAsBytes(pdfBytes);

      try {
        // Test text extraction using Syncfusion
        final extractedText = await _extractTextFromPdf(tempFile.path);

        // Verify the text was extracted correctly
        expect(extractedText, contains('test PDF document'));
        expect(extractedText, contains('Blood pressure 120/80'));
        expect(extractedText, contains('John Doe'));
        expect(extractedText, contains('2024-01-15'));

        print('Extracted text: $extractedText');
      } finally {
        // Clean up
        if (await tempFile.exists()) {
          await tempFile.delete();
        }
      }
    });

    test('should handle text chunking correctly', () {
      // Create a text that's definitely longer than 1000 characters
      const baseText =
          'This is a very long text that should be split into multiple chunks. '
          'Each chunk should have proper overlap to maintain context. '
          'This is important for health documents where context matters. '
          'For example, when processing medical records, lab results, or prescription information, '
          'we need to ensure that related information stays together or has proper overlap. '
          'The chunking algorithm should break at word boundaries when possible and maintain '
          'semantic coherence across chunks. This helps with better embedding generation and '
          'more accurate retrieval during search operations. ';

      // Repeat the text to ensure it's longer than 1000 characters
      final longText = baseText * 5; // This will be ~2000+ characters

      final chunks = _createTextChunks(longText, 'test-doc-id');

      expect(chunks.length, greaterThan(1));
      expect(chunks.first.length, lessThanOrEqualTo(1000));

      // Check that chunks have some overlap (if there are multiple chunks)
      if (chunks.length > 1) {
        // The second chunk should start with some text from the first chunk
        final firstChunkEnd = chunks[0].substring(chunks[0].length - 100);
        expect(chunks[1], contains(firstChunkEnd.split(' ').last));
      }

      print('Number of chunks: ${chunks.length}');
      for (int i = 0; i < chunks.length; i++) {
        print('Chunk $i length: ${chunks[i].length}');
      }
    });
  });
}

// Helper method to test PDF text extraction (mirrors the actual implementation)
Future<String> _extractTextFromPdf(String filePath) async {
  try {
    final bytes = await File(filePath).readAsBytes();
    final document = PdfDocument(inputBytes: bytes);

    final extractedText = PdfTextExtractor(document).extractText();
    document.dispose();

    if (extractedText.isNotEmpty) {
      return extractedText.trim();
    } else {
      return 'No extractable text found in PDF';
    }
  } catch (e) {
    return 'Text extraction failed: ${e.toString()}';
  }
}

// Helper method to test text chunking (mirrors the actual implementation)
List<String> _createTextChunks(String text, String docId) {
  const chunkSize = 1000;
  const overlap = 200;

  final chunks = <String>[];
  final cleanText = text.trim().replaceAll(RegExp(r'\s+'), ' ');

  if (cleanText.length <= chunkSize) {
    chunks.add(cleanText);
    return chunks;
  }

  int start = 0;

  while (start < cleanText.length) {
    int end = start + chunkSize;

    if (end < cleanText.length) {
      int lastSpace = cleanText.lastIndexOf(' ', end);
      if (lastSpace > start + (chunkSize * 0.5)) {
        end = lastSpace;
      }
    } else {
      end = cleanText.length;
    }

    final chunk = cleanText.substring(start, end).trim();
    if (chunk.isNotEmpty) {
      chunks.add(chunk);
    }

    if (end >= cleanText.length) break;

    start = end - overlap;
    if (start < 0) start = 0;
  }

  return chunks.where((chunk) => chunk.trim().isNotEmpty).toList();
}
