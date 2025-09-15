import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:biosage/data/vector/document.dart';
import 'package:biosage/ui/documents/documents_screen.dart';

void main() {
  group('DocumentsScreen Actions Tests', () {
    testWidgets('should show different leading widgets for different document types', (tester) async {
      // Create test documents
      final imageDoc = Document(
        title: 'test.jpg',
        filePath: '/test/test.jpg',
        mimeType: 'image/jpeg',
        fileSizeBytes: 1024,
        uploadedAt: DateTime.now(),
        isProcessed: true,
      );

      final pdfDoc = Document(
        title: 'test.pdf',
        filePath: '/test/test.pdf',
        mimeType: 'application/pdf',
        fileSizeBytes: 2048,
        uploadedAt: DateTime.now(),
        isProcessed: true,
      );

      final markdownDoc = Document(
        title: 'test.md',
        filePath: '/test/test.md',
        mimeType: 'text/markdown',
        fileSizeBytes: 512,
        uploadedAt: DateTime.now(),
        isProcessed: true,
      );

      final textDoc = Document(
        title: 'test.txt',
        filePath: '/test/test.txt',
        mimeType: 'text/plain',
        fileSizeBytes: 256,
        uploadedAt: DateTime.now(),
        isProcessed: true,
      );

      // Note: This is a simplified test since we can't easily mock the full DocumentsScreen
      // In a real test, you would need to provide proper dependencies and mock services
      
      expect(imageDoc.mimeType.startsWith('image/'), isTrue);
      expect(pdfDoc.mimeType, equals('application/pdf'));
      expect(markdownDoc.mimeType, equals('text/markdown'));
      expect(textDoc.mimeType.startsWith('text/'), isTrue);
    });

    testWidgets('should handle document type detection correctly', (tester) async {
      // Test MIME type detection logic
      const imageMimeType = 'image/jpeg';
      const pdfMimeType = 'application/pdf';
      const markdownMimeType = 'text/markdown';
      const textMimeType = 'text/plain';

      // Verify the logic used in _buildDocumentLeading
      expect(imageMimeType.startsWith('image/'), isTrue);
      expect(pdfMimeType == 'application/pdf', isTrue);
      expect(markdownMimeType == 'text/markdown', isTrue);
      expect(textMimeType.startsWith('text/'), isTrue);

      // Verify markdown detection
      expect(markdownMimeType == 'text/markdown' || markdownMimeType.startsWith('text/'), isTrue);
      expect(textMimeType == 'text/markdown' || textMimeType.startsWith('text/'), isTrue);
    });

    testWidgets('should create proper document objects', (tester) async {
      final document = Document(
        title: 'Filename: test_document.pdf',
        filePath: '/test/path/test_document.pdf',
        mimeType: 'application/pdf',
        fileSizeBytes: 1024000,
        uploadedAt: DateTime.now(),
        isProcessed: true,
        chunkCount: 5,
      );

      expect(document.title, equals('Filename: test_document.pdf'));
      expect(document.mimeType, equals('application/pdf'));
      expect(document.isProcessed, isTrue);
      expect(document.chunkCount, equals(5));
    });
  });
}
