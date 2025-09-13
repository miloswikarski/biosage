import 'package:flutter_test/flutter_test.dart';
import 'package:biosage/services/ai_assistant_service.dart';
import 'dart:convert';

void main() {
  group('ChatMessage JSON Handling', () {
    test('should handle normal content correctly', () {
      final message = ChatMessage(
        id: '1',
        content: 'Hello, this is a normal message.',
        isUser: true,
        timestamp: DateTime(2024, 1, 1),
      );

      final json = message.toJson();
      final restored = ChatMessage.fromJson(json);

      expect(restored.id, equals('1'));
      expect(restored.content, equals('Hello, this is a normal message.'));
      expect(restored.isUser, equals(true));
    });

    test('should handle markdown content correctly', () {
      final message = ChatMessage(
        id: '2',
        content: '''# Heading
        
**Bold text** and *italic text*

- List item 1
- List item 2

```dart
void main() {
  print("Hello World");
}
```

> This is a quote

[Link](https://example.com)''',
        isUser: false,
        timestamp: DateTime(2024, 1, 1),
      );

      final json = message.toJson();
      final jsonString = jsonEncode(json);
      final decodedJson = jsonDecode(jsonString) as Map<String, dynamic>;
      final restored = ChatMessage.fromJson(decodedJson);

      expect(restored.id, equals('2'));
      expect(restored.content.contains('# Heading'), isTrue);
      expect(restored.content.contains('**Bold text**'), isTrue);
      expect(restored.isUser, equals(false));
    });

    test('should handle special characters correctly', () {
      final message = ChatMessage(
        id: '3',
        content: 'Content with "quotes", \\backslashes\\, and \ttabs\t',
        isUser: true,
        timestamp: DateTime(2024, 1, 1),
      );

      final json = message.toJson();
      final jsonString = jsonEncode(json);
      final decodedJson = jsonDecode(jsonString) as Map<String, dynamic>;
      final restored = ChatMessage.fromJson(decodedJson);

      expect(restored.id, equals('3'));
      expect(restored.content.contains('"quotes"'), isTrue);
      expect(restored.content.contains('\\backslashes\\'), isTrue);
      expect(restored.isUser, equals(true));
    });

    test('should handle null characters and BOM', () {
      final message = ChatMessage(
        id: '4',
        content: 'Content with\u0000null chars and \uFEFFBOM',
        isUser: false,
        timestamp: DateTime(2024, 1, 1),
      );

      final json = message.toJson();
      final jsonString = jsonEncode(json);
      final decodedJson = jsonDecode(jsonString) as Map<String, dynamic>;
      final restored = ChatMessage.fromJson(decodedJson);

      expect(restored.id, equals('4'));
      expect(restored.content.contains('\u0000'), isFalse);
      expect(restored.content.contains('\uFEFF'), isFalse);
      expect(restored.content, equals('Content withnull chars and BOM'));
    });

    test('should handle line endings correctly', () {
      final message = ChatMessage(
        id: '5',
        content: 'Line 1\r\nLine 2\rLine 3\nLine 4',
        isUser: true,
        timestamp: DateTime(2024, 1, 1),
      );

      final json = message.toJson();
      final jsonString = jsonEncode(json);
      final decodedJson = jsonDecode(jsonString) as Map<String, dynamic>;
      final restored = ChatMessage.fromJson(decodedJson);

      expect(restored.id, equals('5'));
      expect(restored.content, equals('Line 1\nLine 2\nLine 3\nLine 4'));
    });

    test('should handle empty and invalid content gracefully', () {
      final invalidJson = {
        'id': '6',
        'content': null,
        'isUser': true,
        'timestamp': '2024-01-01T00:00:00.000Z',
      };

      final restored = ChatMessage.fromJson(invalidJson);

      expect(restored.id, equals('6'));
      expect(restored.content, equals(''));
      expect(restored.isUser, equals(true));
    });

    test('should handle corrupted JSON gracefully', () {
      final corruptedJson = {'invalid': 'data'};

      final restored = ChatMessage.fromJson(corruptedJson);

      // With missing fields, it should return empty content but valid structure
      expect(restored.content, equals(''));
      expect(restored.isUser, equals(false));
      expect(restored.id, equals('')); // ID will be empty when not provided
    });

    test('should handle sources correctly', () {
      final message = ChatMessage(
        id: '7',
        content: 'Message with sources',
        isUser: false,
        timestamp: DateTime(2024, 1, 1),
        sources: ['doc1.pdf', 'doc2.txt'],
      );

      final json = message.toJson();
      final jsonString = jsonEncode(json);
      final decodedJson = jsonDecode(jsonString) as Map<String, dynamic>;
      final restored = ChatMessage.fromJson(decodedJson);

      expect(restored.sources, isNotNull);
      expect(restored.sources!.length, equals(2));
      expect(restored.sources!.contains('doc1.pdf'), isTrue);
      expect(restored.sources!.contains('doc2.txt'), isTrue);
    });
  });
}
