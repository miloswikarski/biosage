import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables.dart';

part 'experiments_dao.g.dart';

@DriftAccessor(tables: [Experiments, ExperimentLogs, ExperimentCorrelations])
class ExperimentsDao extends DatabaseAccessor<AppDatabase>
    with _$ExperimentsDaoMixin {
  final AppDatabase _db;
  ExperimentsDao(this._db) : super(_db);

  // --- Experiments CRUD ---

  /// Create a new experiment
  Future<int> createExperiment({
    required String title,
    required String description,
    required String category,
    required DateTime startDate,
    DateTime? endDate,
    String status = 'active',
    String? parameters,
    String? trackedMetrics,
    String? notes,
  }) {
    return into(experiments).insert(
      ExperimentsCompanion(
        title: Value(title),
        description: Value(description),
        category: Value(category),
        startDate: Value(startDate),
        endDate: Value(endDate),
        status: Value(status),
        parameters: Value(parameters),
        trackedMetrics: Value(trackedMetrics),
        notes: Value(notes),
      ),
    );
  }

  /// Get all experiments
  Future<List<Experiment>> getAllExperiments() {
    return select(experiments).get();
  }

  /// Get active experiments
  Future<List<Experiment>> getActiveExperiments() {
    return (select(experiments)..where((e) => e.status.equals('active'))).get();
  }

  /// Get experiments by category
  Future<List<Experiment>> getExperimentsByCategory(String category) {
    return (select(
      experiments,
    )..where((e) => e.category.equals(category))).get();
  }

  /// Get experiment by ID
  Future<Experiment?> getExperimentById(int id) {
    return (select(
      experiments,
    )..where((e) => e.id.equals(id))).getSingleOrNull();
  }

  /// Update experiment
  Future<bool> updateExperiment(int id, ExperimentsCompanion companion) async {
    final updated = await (update(
      experiments,
    )..where((e) => e.id.equals(id))).write(companion);
    return updated > 0;
  }

  /// Delete experiment (cascades to logs and correlations)
  Future<bool> deleteExperiment(int id) async {
    final deleted = await (delete(
      experiments,
    )..where((e) => e.id.equals(id))).go();
    return deleted > 0;
  }

  /// Complete experiment (set end date and status)
  Future<bool> completeExperiment(int id, DateTime endDate) {
    return updateExperiment(
      id,
      ExperimentsCompanion(
        endDate: Value(endDate),
        status: const Value('completed'),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  // --- Experiment Logs CRUD ---

  /// Log daily experiment entry
  Future<void> logExperimentEntry({
    required int experimentId,
    required int ymd,
    bool completed = false,
    String? dosage,
    String? timeOfDay,
    String? notes,
    String? sideEffects,
    int? rating,
  }) {
    return into(experimentLogs).insertOnConflictUpdate(
      ExperimentLogsCompanion(
        experimentId: Value(experimentId),
        ymd: Value(ymd),
        completed: Value(completed),
        dosage: Value(dosage),
        timeOfDay: Value(timeOfDay),
        notes: Value(notes),
        sideEffects: Value(sideEffects),
        rating: Value(rating),
      ),
    );
  }

  /// Get experiment logs for a date range
  Future<List<ExperimentLog>> getExperimentLogs(
    int experimentId,
    int startYmd,
    int endYmd,
  ) {
    return (select(experimentLogs)
          ..where((log) => log.experimentId.equals(experimentId))
          ..where((log) => log.ymd.isBetweenValues(startYmd, endYmd))
          ..orderBy([(log) => OrderingTerm.desc(log.ymd)]))
        .get();
  }

  /// Get recent experiment logs (last 30 days)
  Future<List<ExperimentLog>> getRecentExperimentLogs(int experimentId) {
    final thirtyDaysAgo = _getYmdDaysAgo(30);
    final today = _getYmdToday();
    return getExperimentLogs(experimentId, thirtyDaysAgo, today);
  }

  /// Get experiment log for specific date
  Future<ExperimentLog?> getExperimentLogForDate(int experimentId, int ymd) {
    return (select(experimentLogs)
          ..where((log) => log.experimentId.equals(experimentId))
          ..where((log) => log.ymd.equals(ymd)))
        .getSingleOrNull();
  }

  /// Get compliance rate for experiment (percentage of days completed)
  Future<double> getComplianceRate(int experimentId, int days) async {
    final startYmd = _getYmdDaysAgo(days);
    final endYmd = _getYmdToday();

    final logs = await getExperimentLogs(experimentId, startYmd, endYmd);
    if (logs.isEmpty) return 0.0;

    final completedDays = logs.where((log) => log.completed).length;
    return completedDays / logs.length;
  }

  // --- Experiment Correlations ---

  /// Update correlation for a metric
  Future<void> updateCorrelation({
    required int experimentId,
    required String metricName,
    double? baselineValue,
    double? currentValue,
    double? percentChange,
    double? pValue,
    int dataPoints = 0,
  }) {
    return into(experimentCorrelations).insertOnConflictUpdate(
      ExperimentCorrelationsCompanion(
        experimentId: Value(experimentId),
        metricName: Value(metricName),
        baselineValue: Value(baselineValue),
        currentValue: Value(currentValue),
        percentChange: Value(percentChange),
        pValue: Value(pValue),
        dataPoints: Value(dataPoints),
        lastCalculated: Value(DateTime.now()),
      ),
    );
  }

  /// Get correlations for an experiment
  Future<List<ExperimentCorrelation>> getExperimentCorrelations(
    int experimentId,
  ) {
    return (select(experimentCorrelations)
          ..where((c) => c.experimentId.equals(experimentId))
          ..orderBy([(c) => OrderingTerm.desc(c.percentChange)]))
        .get();
  }

  /// Get correlation for specific metric
  Future<ExperimentCorrelation?> getCorrelationForMetric(
    int experimentId,
    String metricName,
  ) {
    return (select(experimentCorrelations)
          ..where((c) => c.experimentId.equals(experimentId))
          ..where((c) => c.metricName.equals(metricName)))
        .getSingleOrNull();
  }

  // --- Helper methods ---

  int _getYmdToday() {
    final now = DateTime.now();
    return now.year * 10000 + now.month * 100 + now.day;
  }

  int _getYmdDaysAgo(int days) {
    final date = DateTime.now().subtract(Duration(days: days));
    return date.year * 10000 + date.month * 100 + date.day;
  }

  /// Get experiment statistics
  Future<Map<String, dynamic>> getExperimentStats(int experimentId) async {
    final experiment = await getExperimentById(experimentId);
    if (experiment == null) return {};

    final logs = await getRecentExperimentLogs(experimentId);
    final correlations = await getExperimentCorrelations(experimentId);
    final complianceRate = await getComplianceRate(experimentId, 30);

    return {
      'experiment': experiment,
      'totalLogs': logs.length,
      'completedDays': logs.where((log) => log.completed).length,
      'complianceRate': complianceRate,
      'averageRating': logs.where((log) => log.rating != null).isEmpty
          ? null
          : logs
                    .where((log) => log.rating != null)
                    .map((log) => log.rating!)
                    .reduce((a, b) => a + b) /
                logs.where((log) => log.rating != null).length,
      'correlations': correlations,
      'daysActive': DateTime.now().difference(experiment.startDate).inDays,
    };
  }
}
