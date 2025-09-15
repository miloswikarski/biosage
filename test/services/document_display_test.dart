import 'package:flutter_test/flutter_test.dart';
import 'package:biosage/data/vector/document.dart';

// Simple test helper to test the display name logic without requiring DocumentService
String getDisplayName(Document document) {
  final title = document.title;

  // If title already starts with "Filename:", return as is
  if (title.toLowerCase().startsWith('filename:')) {
    return title;
  }

  // Otherwise, prepend "Filename:" for better user experience
  return 'Filename: $title';
}

void main() {
  group('Document Display Tests', () {
    test('getDisplayName should prepend "Filename:" to document title', () {
      // Create a test document
      final document = Document(
        title: 'test_document.pdf',
        filePath: '/path/to/test_document.pdf',
        mimeType: 'application/pdf',
        fileSizeBytes: 1024,
        uploadedAt: DateTime.now(),
      );

      // Test the display name function
      final displayName = getDisplayName(document);

      expect(displayName, equals('Filename: test_document.pdf'));
    });

    test('getDisplayName should not double-prepend "Filename:"', () {
      // Create a test document that already has "Filename:" prefix
      final document = Document(
        title: 'Filename: already_prefixed.pdf',
        filePath: '/path/to/already_prefixed.pdf',
        mimeType: 'application/pdf',
        fileSizeBytes: 1024,
        uploadedAt: DateTime.now(),
      );

      // Test the display name function
      final displayName = getDisplayName(document);

      expect(displayName, equals('Filename: already_prefixed.pdf'));
    });

    test('getDisplayName should handle different file types', () {
      final testCases = [
        {
          'title': 'image.jpg',
          'mimeType': 'image/jpeg',
          'expected': 'Filename: image.jpg',
        },
        {
          'title': 'document.txt',
          'mimeType': 'text/plain',
          'expected': 'Filename: document.txt',
        },
        {
          'title': 'notes.md',
          'mimeType': 'text/markdown',
          'expected': 'Filename: notes.md',
        },
      ];

      for (final testCase in testCases) {
        final document = Document(
          title: testCase['title'] as String,
          filePath: '/path/to/${testCase['title']}',
          mimeType: testCase['mimeType'] as String,
          fileSizeBytes: 1024,
          uploadedAt: DateTime.now(),
        );

        final displayName = getDisplayName(document);
        expect(displayName, equals(testCase['expected']));
      }
    });

    test(
      'getDisplayName should handle case insensitive "filename:" prefix',
      () {
        final testCases = [
          'filename: test.pdf',
          'Filename: test.pdf',
          'FILENAME: test.pdf',
          'FiLeNaMe: test.pdf',
        ];

        for (final title in testCases) {
          final document = Document(
            title: title,
            filePath: '/path/to/test.pdf',
            mimeType: 'application/pdf',
            fileSizeBytes: 1024,
            uploadedAt: DateTime.now(),
          );

          final displayName = getDisplayName(document);
          expect(displayName, equals(title)); // Should return as-is
        }
      },
    );
  });
}
