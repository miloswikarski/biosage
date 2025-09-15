import 'dart:io';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import '../../data/vector/document.dart';

class DocumentViewer extends StatelessWidget {
  final Document document;
  final bool isPreview;
  final double? height;

  const DocumentViewer({
    super.key,
    required this.document,
    this.isPreview = false,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (document.mimeType.startsWith('image/')) {
      return _buildImageViewer(context, theme);
    } else if (document.mimeType == 'application/pdf') {
      return _buildPdfViewer(context, theme);
    } else if (document.mimeType.startsWith('text/')) {
      return _buildTextViewer(context, theme);
    } else {
      return _buildUnsupportedViewer(context, theme);
    }
  }

  Widget _buildImageViewer(BuildContext context, ThemeData theme) {
    final file = File(document.filePath);

    if (!file.existsSync()) {
      return _buildErrorViewer(context, theme, 'Image file not found');
    }

    if (isPreview) {
      return Container(
        height: height ?? 120,
        width: double.infinity,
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
              return _buildErrorViewer(context, theme, 'Failed to load image');
            },
          ),
        ),
      );
    }

    return Container(
      height: height ?? 400,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: theme.dividerColor),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: InteractiveViewer(
          panEnabled: true,
          scaleEnabled: true,
          minScale: 0.5,
          maxScale: 4.0,
          child: Image.file(
            file,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return _buildErrorViewer(context, theme, 'Failed to load image');
            },
          ),
        ),
      ),
    );
  }

  Widget _buildPdfViewer(BuildContext context, ThemeData theme) {
    final file = File(document.filePath);

    if (!file.existsSync()) {
      return _buildErrorViewer(context, theme, 'PDF file not found');
    }

    if (isPreview) {
      return Container(
        height: height ?? 120,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: theme.dividerColor),
          color: theme.colorScheme.surfaceContainerHighest,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.picture_as_pdf,
              size: 48,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(height: 8),
            Text(
              'PDF Document',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            Text(
              'Tap to view',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      height: height ?? 600,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: theme.dividerColor),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: SfPdfViewer.file(
          file,
          enableDoubleTapZooming: true,
          enableTextSelection: true,
          onDocumentLoadFailed: (details) {
            debugPrint('PDF load failed: ${details.error}');
          },
        ),
      ),
    );
  }

  Widget _buildTextViewer(BuildContext context, ThemeData theme) {
    if (isPreview) {
      return Container(
        height: height ?? 120,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: theme.dividerColor),
          color: theme.colorScheme.surfaceContainerHighest,
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.description,
                    size: 20,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Text Document',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Text(
                  document.extractedText?.substring(
                        0,
                        document.extractedText!.length > 100
                            ? 100
                            : document.extractedText!.length,
                      ) ??
                      'No text content available',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      height: height ?? 400,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: theme.dividerColor),
      ),
      child: _buildTextContent(theme),
    );
  }

  Widget _buildTextContent(ThemeData theme) {
    final content = document.extractedText ?? 'No text content available';

    // For markdown files, use Markdown widget
    if (document.mimeType == 'text/markdown') {
      return Markdown(
        data: content,
        selectable: true,
        padding: const EdgeInsets.all(16),
        styleSheet: MarkdownStyleSheet.fromTheme(theme).copyWith(
          p: theme.textTheme.bodyMedium,
          h1: theme.textTheme.headlineMedium,
          h2: theme.textTheme.headlineSmall,
          h3: theme.textTheme.titleLarge,
          h4: theme.textTheme.titleMedium,
          h5: theme.textTheme.titleSmall,
          h6: theme.textTheme.labelLarge,
        ),
      );
    }

    // For plain text files, use SelectableText
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: SelectableText(content, style: theme.textTheme.bodyMedium),
    );
  }

  Widget _buildUnsupportedViewer(BuildContext context, ThemeData theme) {
    return Container(
      height: height ?? 120,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: theme.dividerColor),
        color: theme.colorScheme.surfaceContainerHighest,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.insert_drive_file,
            size: 48,
            color: theme.colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: 8),
          Text(
            'Unsupported Format',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            document.mimeType,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorViewer(
    BuildContext context,
    ThemeData theme,
    String message,
  ) {
    return Container(
      height: height ?? 120,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: theme.colorScheme.error),
        color: theme.colorScheme.errorContainer,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 48,
            color: theme.colorScheme.onErrorContainer,
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onErrorContainer,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
