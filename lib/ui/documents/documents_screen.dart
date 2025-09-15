import 'dart:io';
import 'package:flutter/material.dart';
import 'package:biosage/l10n/app_localizations.dart';
import 'package:biosage/data/vector/document.dart';
import 'package:biosage/data/vector/objectbox_store.dart';
import 'package:biosage/services/document_service.dart';
import 'document_detail_screen.dart';
import 'pdf_viewer_screen.dart';
import 'image_viewer_screen.dart';

class DocumentsScreen extends StatefulWidget {
  const DocumentsScreen({super.key});

  @override
  State<DocumentsScreen> createState() => _DocumentsScreenState();
}

class _DocumentsScreenState extends State<DocumentsScreen> {
  ObjectBox? _objectBox;
  DocumentService? _documentService;
  List<Document> _documents = [];
  bool _loading = false;
  bool _isInitialized = false;
  String? _initError;

  @override
  void initState() {
    super.initState();
    _initServices();
  }

  Future<void> _initServices() async {
    try {
      _objectBox = await ObjectBox.create();
      _documentService = DocumentService(_objectBox!);
      setState(() {
        _isInitialized = true;
      });
      _loadDocuments();
    } catch (e) {
      setState(() {
        _initError = e.toString();
      });
    }
  }

  void _loadDocuments() {
    if (_documentService != null) {
      setState(() {
        _documents = _documentService!.getAllDocuments();
      });
    }
  }

  Future<void> _uploadDocument() async {
    if (_documentService == null) return;

    setState(() => _loading = true);

    try {
      final document = await _documentService!.pickAndUploadDocument();
      if (document != null) {
        _loadDocuments();

        // Process document in background
        _processDocument(document);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error uploading document: $e')));
      }
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _processDocument(Document document) async {
    if (_documentService == null) return;

    try {
      await _documentService!.processDocument(document);
      _loadDocuments(); // Refresh to show processed status

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Document "${document.title}" processed successfully',
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error processing document: $e')),
        );
      }
    }
  }

  Future<void> _handleUploadOption(String option) async {
    switch (option) {
      case 'file':
        await _uploadDocument();
        break;
      case 'camera':
        await _captureImageFromCamera();
        break;
      case 'gallery':
        await _pickImageFromGallery();
        break;
      case 'multiple':
        await _pickMultipleImages();
        break;
    }
  }

  Future<void> _captureImageFromCamera() async {
    if (_documentService == null) return;

    setState(() => _loading = true);

    try {
      final document = await _documentService!.pickImageFromCamera();
      if (document != null) {
        _loadDocuments();
        _processDocument(document);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Image captured and processing...'),
              backgroundColor: Colors.green,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error capturing image: $e'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }

    setState(() => _loading = false);
  }

  Future<void> _pickImageFromGallery() async {
    if (_documentService == null) return;

    setState(() => _loading = true);

    try {
      final document = await _documentService!.pickImageFromGallery();
      if (document != null) {
        _loadDocuments();
        _processDocument(document);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Image selected and processing...'),
              backgroundColor: Colors.green,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error selecting image: $e'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }

    setState(() => _loading = false);
  }

  Future<void> _pickMultipleImages() async {
    if (_documentService == null) return;

    setState(() => _loading = true);

    try {
      final documents = await _documentService!.pickMultipleImagesFromGallery();
      if (documents.isNotEmpty) {
        _loadDocuments();

        // Process all documents
        for (final document in documents) {
          _processDocument(document);
        }

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '${documents.length} images selected and processing...',
              ),
              backgroundColor: Colors.green,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error selecting images: $e'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }

    setState(() => _loading = false);
  }

  Future<void> _deleteDocument(Document document) async {
    if (_documentService != null) {
      try {
        await _documentService!.deleteDocument(document);
        _loadDocuments();

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Document "${document.title}" deleted')),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error deleting document: $e')),
          );
        }
      }
    }
  }

  @override
  void dispose() {
    _documentService?.dispose();
    _objectBox?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    // Show loading state during initialization
    if (!_isInitialized && _initError == null) {
      return Scaffold(
        appBar: AppBar(title: Text(t.documentsTitle)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    // Show error state if initialization failed
    if (_initError != null) {
      return Scaffold(
        appBar: AppBar(title: Text(t.documentsTitle)),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              const Text(
                'Initialization Error',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                _initError!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _initError = null;
                  });
                  _initServices();
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(t.documentsTitle),
        actions: [
          PopupMenuButton<String>(
            onSelected: _handleUploadOption,
            enabled: !_loading && _isInitialized,
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'file',
                child: ListTile(
                  leading: Icon(Icons.upload_file),
                  title: Text('Upload File'),
                  subtitle: Text('PDF, text files'),
                ),
              ),
              const PopupMenuItem(
                value: 'camera',
                child: ListTile(
                  leading: Icon(Icons.camera_alt),
                  title: Text('Take Photo'),
                  subtitle: Text('Capture with camera'),
                ),
              ),
              const PopupMenuItem(
                value: 'gallery',
                child: ListTile(
                  leading: Icon(Icons.photo_library),
                  title: Text('From Gallery'),
                  subtitle: Text('Select image'),
                ),
              ),
              const PopupMenuItem(
                value: 'multiple',
                child: ListTile(
                  leading: Icon(Icons.photo_library_outlined),
                  title: Text('Multiple Images'),
                  subtitle: Text('Select multiple'),
                ),
              ),
            ],
            child: const Icon(Icons.add),
          ),
        ],
      ),
      body: _documents.isEmpty ? _buildEmptyState(t) : _buildDocumentsList(),
    );
  }

  Widget _buildEmptyState(AppLocalizations t) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.description_outlined,
            size: 64,
            color: Theme.of(context).colorScheme.outline,
          ),
          const SizedBox(height: 16),
          Text(
            'No documents yet',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'Upload documents or capture images to get started',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.outline,
            ),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: _loading ? null : () => _handleUploadOption('file'),
            icon: _loading
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.add),
            label: Text(_loading ? 'Processing...' : 'Add Content'),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentsList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _documents.length,
      itemBuilder: (context, index) {
        final document = _documents[index];
        return _buildDocumentCard(document);
      },
    );
  }

  Widget _buildDocumentCard(Document document) {
    final theme = Theme.of(context);
    final isProcessed = document.isProcessed;
    final displayName =
        _documentService?.getDisplayName(document) ?? document.title;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Dismissible(
        key: Key('document_${document.id}'),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20),
          decoration: BoxDecoration(
            color: theme.colorScheme.errorContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.delete,
            color: theme.colorScheme.onErrorContainer,
            size: 28,
          ),
        ),
        confirmDismiss: (direction) async {
          return await _showDeleteConfirmation(document);
        },
        onDismissed: (direction) {
          _deleteDocument(document);
        },
        child: ListTile(
          leading: _buildDocumentLeading(document, theme, isProcessed),
          title: Text(
            displayName,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(_formatFileSize(document.fileSizeBytes)),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(
                    isProcessed ? Icons.check_circle : Icons.schedule,
                    size: 16,
                    color: isProcessed ? Colors.green : Colors.orange,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    isProcessed
                        ? '${document.chunkCount} chunks'
                        : 'Processing...',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ],
          ),
          trailing: isProcessed ? _buildDocumentActions(document) : null,
          onTap: isProcessed ? () => _handleDocumentTap(document) : null,
        ),
      ),
    );
  }

  Widget _buildDocumentLeading(
    Document document,
    ThemeData theme,
    bool isProcessed,
  ) {
    // For images, show thumbnail
    if (document.mimeType.startsWith('image/') && isProcessed) {
      final file = File(document.filePath);
      if (file.existsSync()) {
        return Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: theme.dividerColor),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.file(
              file,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return _buildDefaultAvatar(
                  theme,
                  isProcessed,
                  document.mimeType,
                );
              },
            ),
          ),
        );
      }
    }

    // For PDFs, make the icon tappable to open PDF viewer
    if (document.mimeType == 'application/pdf' && isProcessed) {
      return GestureDetector(
        onTap: () => _openPdfViewer(document),
        child: CircleAvatar(
          backgroundColor: theme.colorScheme.primaryContainer,
          child: Icon(
            Icons.picture_as_pdf,
            color: theme.colorScheme.onPrimaryContainer,
          ),
        ),
      );
    }

    // For text/markdown files, make the icon tappable to open document detail
    if ((document.mimeType == 'text/markdown' ||
            document.mimeType.startsWith('text/')) &&
        isProcessed) {
      return GestureDetector(
        onTap: () => _showDocumentDetails(document),
        child: CircleAvatar(
          backgroundColor: theme.colorScheme.secondaryContainer,
          child: Icon(
            document.mimeType == 'text/markdown'
                ? Icons.article
                : Icons.description,
            color: theme.colorScheme.onSecondaryContainer,
          ),
        ),
      );
    }

    // Default avatar for other types
    return _buildDefaultAvatar(theme, isProcessed, document.mimeType);
  }

  Widget _buildDefaultAvatar(
    ThemeData theme,
    bool isProcessed,
    String mimeType,
  ) {
    return CircleAvatar(
      backgroundColor: isProcessed
          ? theme.colorScheme.primaryContainer
          : theme.colorScheme.surfaceContainerHighest,
      child: Icon(
        _getDocumentIcon(mimeType),
        color: isProcessed
            ? theme.colorScheme.onPrimaryContainer
            : theme.colorScheme.onSurfaceVariant,
      ),
    );
  }

  void _handleDocumentTap(Document document) {
    // if (document.mimeType == 'application/pdf') {
    //   _openPdfViewer(document);
    // } else {
    _showDocumentDetails(document);
    // }
  }

  void _openPdfViewer(Document document) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => PdfViewerScreen(document: document),
      ),
    );
  }

  Widget? _buildDocumentActions(Document document) {
    // Only show popup menu for images (since PDFs and text files have tappable icons)
    if (document.mimeType.startsWith('image/')) {
      return PopupMenuButton<String>(
        onSelected: (value) {
          switch (value) {
            case 'view':
              _showImageViewer(document);
              break;
          }
        },
        itemBuilder: (context) => [
          const PopupMenuItem(
            value: 'view',
            child: ListTile(
              leading: Icon(Icons.open_in_new),
              title: Text('View'),
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ],
      );
    } else if (document.mimeType == 'application/pdf') {
      return IconButton(
        icon: const Icon(Icons.open_in_new),
        onPressed: () => _openPdfViewer(document),
      );
    }

    // For text files, no popup menu needed since icons are tappable
    return null;
  }

  void _showImageViewer(Document document) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => ImageViewerScreen(document: document),
      ),
    );
  }

  Future<bool?> _showDeleteConfirmation(Document document) async {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Delete'),
        content: Text('Are you sure you want to delete "${document.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _showDocumentDetails(Document document) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => DocumentDetailScreen(document: document),
      ),
    );
  }

  IconData _getDocumentIcon(String mimeType) {
    switch (mimeType) {
      case 'application/pdf':
        return Icons.picture_as_pdf;
      case 'text/plain':
        return Icons.description;
      case 'text/markdown':
        return Icons.article;
      case 'image/jpeg':
      case 'image/jpg':
      case 'image/png':
      case 'image/gif':
      case 'image/bmp':
      case 'image/webp':
      case 'image/tiff':
      case 'image/tif':
        return Icons.image;
      default:
        return Icons.insert_drive_file;
    }
  }

  String _formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}
