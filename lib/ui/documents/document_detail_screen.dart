import 'package:flutter/material.dart';
import 'package:biosage/l10n/app_localizations.dart';
import '../../data/vector/document.dart';
import '../../data/vector/objectbox_store.dart';
import '../../services/document_service.dart';
import 'document_viewer.dart';
import 'pdf_viewer_screen.dart';

class DocumentDetailScreen extends StatefulWidget {
  final Document document;

  const DocumentDetailScreen({super.key, required this.document});

  @override
  State<DocumentDetailScreen> createState() => _DocumentDetailScreenState();
}

class _DocumentDetailScreenState extends State<DocumentDetailScreen> {
  ObjectBox? _objectBox;
  DocumentService? _documentService;
  late TextEditingController _notesController;
  bool _isInitialized = false;
  bool _isGeneratingNotes = false;
  bool _isSaving = false;
  String? _initError;
  Document? _currentDocument;

  @override
  void initState() {
    super.initState();
    _currentDocument = widget.document;
    _notesController = TextEditingController(
      text: _currentDocument?.notes ?? '',
    );
    _initServices();
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _initServices() async {
    try {
      _objectBox = await ObjectBox.create();
      _documentService = DocumentService(_objectBox!);
      setState(() {
        _isInitialized = true;
      });
      // Refresh document data
      _refreshDocument();
    } catch (e) {
      setState(() {
        _initError = e.toString();
      });
    }
  }

  void _refreshDocument() {
    if (_documentService != null && _currentDocument != null) {
      final refreshed = _documentService!.getDocumentWithNotes(
        _currentDocument!.id,
      );
      if (refreshed != null) {
        setState(() {
          _currentDocument = refreshed;
          _notesController.text = _currentDocument?.notes ?? '';
        });
      }
    }
  }

  Future<void> _generateAINotes() async {
    if (_documentService == null || _currentDocument == null) return;

    setState(() {
      _isGeneratingNotes = true;
    });

    try {
      final aiNotes = await _documentService!.generateAINotesForDocument(
        _currentDocument!,
      );
      if (aiNotes != null && aiNotes.isNotEmpty) {
        setState(() {
          _notesController.text = aiNotes;
        });

        // Show snackbar to indicate AI generation
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(AppLocalizations.of(context)!.aiNotesGenerated),
              backgroundColor: Colors.green,
            ),
          );
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                AppLocalizations.of(context)!.aiNotesGenerationFailed,
              ),
              backgroundColor: Colors.orange,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error generating AI notes: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      setState(() {
        _isGeneratingNotes = false;
      });
    }
  }

  Future<void> _saveNotes() async {
    if (_documentService == null || _currentDocument == null) return;

    setState(() {
      _isSaving = true;
    });

    try {
      await _documentService!.updateDocumentNotes(
        _currentDocument!,
        _notesController.text,
      );
      _refreshDocument();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.notesSaved),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving notes: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      setState(() {
        _isSaving = false;
      });
    }
  }

  String _formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    // Show loading state during initialization
    if (!_isInitialized && _initError == null) {
      return Scaffold(
        appBar: AppBar(title: Text(t.documentDetails)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    // Show error state if initialization failed
    if (_initError != null) {
      return Scaffold(
        appBar: AppBar(title: Text(t.documentDetails)),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              const Text('Initialization Error'),
              Text(_initError!),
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

    if (_currentDocument == null) {
      return Scaffold(
        appBar: AppBar(title: Text(t.documentDetails)),
        body: const Center(child: Text('Document not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(t.documentDetails),
        actions: [
          IconButton(
            onPressed: _isSaving ? null : _saveNotes,
            icon: _isSaving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.save),
            tooltip: t.saveNotes,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Document Info Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          _currentDocument!.mimeType.startsWith('image/')
                              ? Icons.image
                              : Icons.description,
                          color: theme.primaryColor,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _documentService?.getDisplayName(
                                  _currentDocument!,
                                ) ??
                                _currentDocument!.title,
                            style: theme.textTheme.titleLarge,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildInfoRow(t.fileType, _currentDocument!.mimeType),
                    _buildInfoRow(
                      t.fileSize,
                      _formatFileSize(_currentDocument!.fileSizeBytes),
                    ),
                    _buildInfoRow(
                      t.uploadedAt,
                      _formatDateTime(_currentDocument!.uploadedAt),
                    ),
                    if (_currentDocument!.processedAt != null)
                      _buildInfoRow(
                        t.processedAt,
                        _formatDateTime(_currentDocument!.processedAt!),
                      ),
                    _buildInfoRow(
                      t.chunksStored,
                      '${_currentDocument!.chunkCount}',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Document Viewer Section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.visibility, color: theme.primaryColor),
                        const SizedBox(width: 8),
                        Text(
                          'Document Preview',
                          style: theme.textTheme.titleMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildDocumentPreview(theme),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Notes Section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.note_add, color: theme.primaryColor),
                        const SizedBox(width: 8),
                        Text(
                          t.documentNotes,
                          style: theme.textTheme.titleMedium,
                        ),
                        const Spacer(),
                        TextButton.icon(
                          onPressed: _isGeneratingNotes
                              ? null
                              : _generateAINotes,
                          icon: _isGeneratingNotes
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.auto_awesome),
                          label: Text(t.generateAINotes),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _notesController,
                      maxLines: 6,
                      decoration: InputDecoration(
                        hintText: t.addNotesHint,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDocumentPreview(ThemeData theme) {
    if (_currentDocument == null) return const SizedBox.shrink();

    // For PDFs, show a preview button instead of embedded viewer
    if (_currentDocument!.mimeType == 'application/pdf') {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: theme.dividerColor),
          color: theme.colorScheme.surfaceContainerHighest,
        ),
        child: Column(
          children: [
            Icon(
              Icons.picture_as_pdf,
              size: 48,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(height: 12),
            Text('PDF Document', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: () => _openPdfViewer(),
              icon: const Icon(Icons.open_in_new),
              label: const Text('Open PDF Viewer'),
            ),
          ],
        ),
      );
    }

    // For other document types, use the regular document viewer
    return DocumentViewer(
      document: _currentDocument!,
      isPreview: false,
      height: 300,
    );
  }

  void _openPdfViewer() {
    if (_currentDocument != null) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => PdfViewerScreen(document: _currentDocument!),
        ),
      );
    }
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
