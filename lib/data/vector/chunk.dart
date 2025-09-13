import 'package:objectbox/objectbox.dart';

@Entity()
class RagChunk {
  @Id()
  int id;

  String docId;
  String text;

  // Store embeddings as a float vector; dimension must match your model
  @Property(type: PropertyType.floatVector)
  List<double> embedding;

  RagChunk({this.id = 0, required this.docId, required this.text, required this.embedding});
}

