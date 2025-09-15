import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:biosage/data/vector/document.dart';
import 'package:biosage/ui/documents/pdf_viewer_screen.dart';

void main() {
  group('PdfViewerScreen Widget Tests', () {
    testWidgets('should display error when PDF file not found', (tester) async {
      final document = Document(
        title: 'test.pdf',
        filePath: '/nonexistent/path/to/test.pdf',
        mimeType: 'application/pdf',
        fileSizeBytes: 1024,
        uploadedAt: DateTime.now(),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: PdfViewerScreen(document: document),
        ),
      );

      // Wait for the file check to complete
      await tester.pump();

      expect(find.text('PDF file not found'), findsOneWidget);
      expect(find.text('Go Back'), findsOneWidget);
      expect(find.byIcon(Icons.error_outline), findsOneWidget);
    });

    testWidgets('should display user-friendly filename in app bar', (tester) async {
      final document = Document(
        title: 'medical_report.pdf',
        filePath: '/nonexistent/path/to/medical_report.pdf',
        mimeType: 'application/pdf',
        fileSizeBytes: 1024,
        uploadedAt: DateTime.now(),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: PdfViewerScreen(document: document),
        ),
      );

      // Wait for the file check to complete
      await tester.pump();

      expect(find.text('Filename: medical_report.pdf'), findsOneWidget);
    });

    testWidgets('should not double-prepend filename prefix', (tester) async {
      final document = Document(
        title: 'Filename: already_prefixed.pdf',
        filePath: '/nonexistent/path/to/already_prefixed.pdf',
        mimeType: 'application/pdf',
        fileSizeBytes: 1024,
        uploadedAt: DateTime.now(),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: PdfViewerScreen(document: document),
        ),
      );

      // Wait for the file check to complete
      await tester.pump();

      expect(find.text('Filename: already_prefixed.pdf'), findsOneWidget);
      // Should not find double prefix
      expect(find.textContaining('Filename: Filename:'), findsNothing);
    });

    testWidgets('should have menu actions in app bar', (tester) async {
      final document = Document(
        title: 'test.pdf',
        filePath: '/nonexistent/path/to/test.pdf',
        mimeType: 'application/pdf',
        fileSizeBytes: 1024,
        uploadedAt: DateTime.now(),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: PdfViewerScreen(document: document),
        ),
      );

      // Wait for the file check to complete
      await tester.pump();

      // Check for zoom out map icon
      expect(find.byIcon(Icons.zoom_out_map), findsOneWidget);
      
      // Check for popup menu button
      expect(find.byType(PopupMenuButton<String>), findsOneWidget);
    });
  });
}
