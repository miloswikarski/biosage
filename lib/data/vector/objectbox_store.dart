import 'package:objectbox/objectbox.dart';
import 'package:path_provider/path_provider.dart';

import '../../objectbox.g.dart' show openStore;
import 'chunk.dart';
import 'document.dart';

class ObjectBox {
  late final Store store;
  late final Box<RagChunk> ragChunks;
  late final Box<Document> documents;

  static ObjectBox? _instance;

  ObjectBox._create(this.store) {
    ragChunks = Box<RagChunk>(store);
    documents = Box<Document>(store);
  }

  static Future<ObjectBox> create() async {
    if (_instance != null) {
      return _instance!;
    }

    final dir = await getApplicationDocumentsDirectory();
    // Each platform gets its own dir; place store in app docs dir
    final store = await openStore(directory: dir.path);
    _instance = ObjectBox._create(store);
    return _instance!;
  }

  void close() {
    store.close();
    _instance = null;
  }
}
