import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:biosage/data/vector/document.dart';
import 'package:biosage/ui/documents/document_viewer.dart';

void main() {
  group('DocumentViewer Widget Tests', () {
    testWidgets('should display error for unsupported document type', (
      tester,
    ) async {
      final document = Document(
        title: 'test.unknown',
        filePath: '/path/to/test.unknown',
        mimeType: 'application/unknown',
        fileSizeBytes: 1024,
        uploadedAt: DateTime.now(),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DocumentViewer(document: document, isPreview: true),
          ),
        ),
      );

      expect(find.text('Unsupported Format'), findsOneWidget);
      expect(find.text('application/unknown'), findsOneWidget);
      expect(find.byIcon(Icons.insert_drive_file), findsOneWidget);
    });

    testWidgets('should display PDF error when file not found', (tester) async {
      final document = Document(
        title: 'test.pdf',
        filePath: '/nonexistent/path/to/test.pdf',
        mimeType: 'application/pdf',
        fileSizeBytes: 1024,
        uploadedAt: DateTime.now(),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DocumentViewer(document: document, isPreview: true),
          ),
        ),
      );

      expect(find.text('PDF file not found'), findsOneWidget);
      expect(find.byIcon(Icons.error_outline), findsOneWidget);
    });

    testWidgets('should display text preview for text documents', (
      tester,
    ) async {
      final document = Document(
        title: 'test.txt',
        filePath: '/path/to/test.txt',
        mimeType: 'text/plain',
        fileSizeBytes: 1024,
        uploadedAt: DateTime.now(),
        extractedText:
            'This is a sample text document with some content for testing purposes.',
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DocumentViewer(document: document, isPreview: true),
          ),
        ),
      );

      expect(find.text('Text Document'), findsOneWidget);
      expect(find.byIcon(Icons.description), findsOneWidget);
      expect(find.textContaining('This is a sample text'), findsOneWidget);
    });

    testWidgets(
      'should display "No text content available" for empty text documents',
      (tester) async {
        final document = Document(
          title: 'empty.txt',
          filePath: '/path/to/empty.txt',
          mimeType: 'text/plain',
          fileSizeBytes: 0,
          uploadedAt: DateTime.now(),
          extractedText: null,
        );

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: DocumentViewer(document: document, isPreview: true),
            ),
          ),
        );

        expect(find.text('Text Document'), findsOneWidget);
        expect(find.text('No text content available'), findsOneWidget);
      },
    );

    testWidgets('should handle different preview heights', (tester) async {
      final document = Document(
        title: 'test.unknown',
        filePath: '/path/to/test.unknown',
        mimeType: 'application/unknown',
        fileSizeBytes: 1024,
        uploadedAt: DateTime.now(),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DocumentViewer(
              document: document,
              isPreview: true,
              height: 200,
            ),
          ),
        ),
      );

      // Check that the widget renders without error
      expect(find.text('Unsupported Format'), findsOneWidget);
      expect(find.byType(DocumentViewer), findsOneWidget);
    });
  });
}
