import 'package:objectbox/objectbox.dart';

@Entity()
class Document {
  @Id()
  int id;

  String title;
  String filePath;
  String mimeType;
  int fileSizeBytes;

  @Property(type: PropertyType.date)
  DateTime uploadedAt;

  @Property(type: PropertyType.date)
  DateTime? processedAt;

  String? extractedText;
  int chunkCount;
  bool isProcessed;
  String? notes;

  Document({
    this.id = 0,
    required this.title,
    required this.filePath,
    required this.mimeType,
    required this.fileSizeBytes,
    required this.uploadedAt,
    this.processedAt,
    this.extractedText,
    this.chunkCount = 0,
    this.isProcessed = false,
    this.notes,
  });
}
