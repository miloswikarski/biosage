import '../app_database.dart';

class ExperimentLogsRepository {
  final AppDatabase db;
  ExperimentLogsRepository(this.db);

  Future<int> add({required DateTime ts, required String experimentId, String? note}) {
    return db.experimentLogDao.insertLog(ts: ts, experimentId: experimentId, note: note);
  }

  Stream<List<ExperimentLog>> watchAll() => db.experimentLogDao.watchAll();
  Future<List<ExperimentLog>> all() => db.experimentLogDao.all();
}

