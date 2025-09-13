import 'chunk.dart';
import 'objectbox_store.dart';

class RagRepository {
  final ObjectBox obx;
  RagRepository(this.obx);

  Future<RagChunk> addChunk({required String docId, required String text, required List<double> embedding}) async {
    final chunk = RagChunk(docId: docId, text: text, embedding: embedding);
    obx.ragChunks.put(chunk);
    return chunk;
  }

  List<RagChunk> getAll() => obx.ragChunks.getAll();

  // TODO: Add vector search once we finalize model dimension and API usage.
  // List<RagChunk> searchNearest(List<double> query, {int limit = 5}) { ... }
}

