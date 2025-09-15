import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:biosage/data/vector/document.dart';
import 'package:biosage/ui/documents/image_viewer_screen.dart';

void main() {
  group('ImageViewerScreen Widget Tests', () {
    testWidgets('should display error when image file not found', (tester) async {
      final document = Document(
        title: 'test.jpg',
        filePath: '/nonexistent/path/to/test.jpg',
        mimeType: 'image/jpeg',
        fileSizeBytes: 1024,
        uploadedAt: DateTime.now(),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: ImageViewerScreen(document: document),
        ),
      );

      // Wait for the file check to complete
      await tester.pump();

      expect(find.text('Image file not found'), findsOneWidget);
      expect(find.text('Go Back'), findsOneWidget);
      expect(find.byIcon(Icons.error_outline), findsOneWidget);
    });

    testWidgets('should display user-friendly filename in app bar', (tester) async {
      final document = Document(
        title: 'medical_scan.jpg',
        filePath: '/nonexistent/path/to/medical_scan.jpg',
        mimeType: 'image/jpeg',
        fileSizeBytes: 1024,
        uploadedAt: DateTime.now(),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: ImageViewerScreen(document: document),
        ),
      );

      // Wait for the file check to complete
      await tester.pump();

      expect(find.text('Filename: medical_scan.jpg'), findsOneWidget);
    });

    testWidgets('should have black background and white foreground', (tester) async {
      final document = Document(
        title: 'test.jpg',
        filePath: '/nonexistent/path/to/test.jpg',
        mimeType: 'image/jpeg',
        fileSizeBytes: 1024,
        uploadedAt: DateTime.now(),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: ImageViewerScreen(document: document),
        ),
      );

      // Wait for the file check to complete
      await tester.pump();

      final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
      expect(scaffold.backgroundColor, equals(Colors.black));

      final appBar = tester.widget<AppBar>(find.byType(AppBar));
      expect(appBar.backgroundColor, equals(Colors.black));
      expect(appBar.foregroundColor, equals(Colors.white));
    });

    testWidgets('should have close button in app bar', (tester) async {
      final document = Document(
        title: 'test.jpg',
        filePath: '/nonexistent/path/to/test.jpg',
        mimeType: 'image/jpeg',
        fileSizeBytes: 1024,
        uploadedAt: DateTime.now(),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: ImageViewerScreen(document: document),
        ),
      );

      // Wait for the file check to complete
      await tester.pump();

      expect(find.byIcon(Icons.close), findsOneWidget);
    });
  });
}
