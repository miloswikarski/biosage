import 'package:flutter_test/flutter_test.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';

import 'package:biosage/data/local/app_database.dart';

void main() {
  group('Supplements DAO', () {
    late AppDatabase db;

    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
    });

    tearDown(() async {
      await db.close();
    });

    test('insert and query supplements', () async {
      final id = await db.supplementDao.createSupplement(
        'Magnesium Glycinate',
        form: 'capsule',
        notes: 'Take in the evening',
      );
      expect(id, greaterThan(0));

      final all = await db.supplementDao.all();
      expect(all.length, 1);
      expect(all.first.name, 'Magnesium Glycinate');
      expect(all.first.form, 'capsule');

      // Update
      final updated = all.first.copyWith(notes: const Value('Nightly'));
      final ok = await db.supplementDao.updateSupplement(updated);
      expect(ok, isTrue);

      final after = await db.supplementDao.all();
      expect(after.first.notes, 'Nightly');

      // Delete
      final deleted = await db.supplementDao.deleteById(after.first.id);
      expect(deleted, 1);
      final empty = await db.supplementDao.all();
      expect(empty, isEmpty);
    });
  });
}
