import 'dart:io';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../../data/vector/document.dart';
import '../../services/document_service.dart';

class PdfViewerScreen extends StatefulWidget {
  final Document document;

  const PdfViewerScreen({super.key, required this.document});

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  final PdfViewerController _pdfViewerController = PdfViewerController();
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _checkFile();
  }

  void _checkFile() {
    final file = File(widget.document.filePath);
    if (!file.existsSync()) {
      setState(() {
        _error = 'PDF file not found';
        _isLoading = false;
      });
    } else {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _pdfViewerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final displayName = _getDisplayName(widget.document);

    return Scaffold(
      appBar: AppBar(
        title: Text(displayName, overflow: TextOverflow.ellipsis),
        actions: [
          IconButton(
            onPressed: () => _pdfViewerController.zoomLevel = 1.0,
            icon: const Icon(Icons.zoom_out_map),
            tooltip: 'Fit to screen',
          ),
          PopupMenuButton<String>(
            onSelected: _handleMenuAction,
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'zoom_in',
                child: ListTile(
                  leading: Icon(Icons.zoom_in),
                  title: Text('Zoom In'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              const PopupMenuItem(
                value: 'zoom_out',
                child: ListTile(
                  leading: Icon(Icons.zoom_out),
                  title: Text('Zoom Out'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              const PopupMenuItem(
                value: 'first_page',
                child: ListTile(
                  leading: Icon(Icons.first_page),
                  title: Text('First Page'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              const PopupMenuItem(
                value: 'last_page',
                child: ListTile(
                  leading: Icon(Icons.last_page),
                  title: Text('Last Page'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
        ],
      ),
      body: _buildBody(theme),
    );
  }

  Widget _buildBody(ThemeData theme) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: theme.colorScheme.error),
            const SizedBox(height: 16),
            Text(
              _error!,
              style: theme.textTheme.headlineSmall?.copyWith(
                color: theme.colorScheme.error,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Go Back'),
            ),
          ],
        ),
      );
    }

    return Container(
      color: theme.colorScheme.surfaceContainerLowest,
      child: SfPdfViewer.file(
        File(widget.document.filePath),
        controller: _pdfViewerController,
        enableDoubleTapZooming: true,
        enableTextSelection: true,
        enableHyperlinkNavigation: true,
        canShowScrollHead: true,
        canShowScrollStatus: true,
        canShowPaginationDialog: true,
        onDocumentLoadFailed: (details) {
          setState(() {
            _error = 'Failed to load PDF: ${details.error}';
          });
        },
      ),
    );
  }

  void _handleMenuAction(String action) {
    switch (action) {
      case 'zoom_in':
        _pdfViewerController.zoomLevel += 0.25;
        break;
      case 'zoom_out':
        _pdfViewerController.zoomLevel -= 0.25;
        break;
      case 'first_page':
        _pdfViewerController.firstPage();
        break;
      case 'last_page':
        _pdfViewerController.lastPage();
        break;
    }
  }

  String _getDisplayName(Document document) {
    final title = document.title;

    // If title already starts with "Filename:", return as is
    if (title.toLowerCase().startsWith('filename:')) {
      return title;
    }

    // Otherwise, prepend "Filename:" for better user experience
    return 'Filename: $title';
  }
}
