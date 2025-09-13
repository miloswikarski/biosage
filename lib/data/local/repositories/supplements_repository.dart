import 'package:drift/drift.dart';

import '../app_database.dart';

class SupplementsRepository {
  final AppDatabase db;
  SupplementsRepository(this.db);

  Future<int> add({required String name, String? form, String? notes}) {
    return db.supplementDao.createSupplement(name, form: form, notes: notes);
  }

  Stream<List<Supplement>> watchAll() => db.supplementDao.watchAll();
  Future<List<Supplement>> all() => db.supplementDao.all();
  Future<bool> update(Supplement s) => db.supplementDao.updateSupplement(s);
  Future<int> deleteById(int id) => db.supplementDao.deleteById(id);
}

