import 'dart:convert';
import '../data/local/app_database.dart';
import 'health_sync_service.dart';

/// Service for managing health experiments and correlations
class ExperimentsService {
  final AppDatabase _database;
  final HealthSyncService _healthSyncService;

  ExperimentsService(this._database, this._healthSyncService);

  /// Create a new experiment
  Future<int> createExperiment({
    required String title,
    required String description,
    required String category,
    required DateTime startDate,
    DateTime? endDate,
    String? dosage,
    String? frequency,
    List<String>? trackedMetrics,
    String? notes,
  }) async {
    // Prepare parameters JSON
    final parameters = <String, dynamic>{};
    if (dosage != null) parameters['dosage'] = dosage;
    if (frequency != null) parameters['frequency'] = frequency;

    final experimentId = await _database.experimentsDao.createExperiment(
      title: title,
      description: description,
      category: category,
      startDate: startDate,
      endDate: endDate,
      parameters: parameters.isNotEmpty ? jsonEncode(parameters) : null,
      trackedMetrics: trackedMetrics != null
          ? jsonEncode(trackedMetrics)
          : null,
      notes: notes,
    );

    // Calculate baseline values for tracked metrics
    if (trackedMetrics != null && trackedMetrics.isNotEmpty) {
      await _calculateBaselines(experimentId, trackedMetrics, startDate);
    }

    return experimentId;
  }

  /// Log daily experiment entry
  Future<void> logExperimentEntry({
    required int experimentId,
    required DateTime date,
    bool completed = false,
    String? dosage,
    String? timeOfDay,
    String? notes,
    String? sideEffects,
    int? rating,
  }) async {
    final ymd = _dateToYmd(date);

    await _database.experimentsDao.logExperimentEntry(
      experimentId: experimentId,
      ymd: ymd,
      completed: completed,
      dosage: dosage,
      timeOfDay: timeOfDay,
      notes: notes,
      sideEffects: sideEffects,
      rating: rating,
    );

    // Update correlations if experiment is active
    final experiment = await _database.experimentsDao.getExperimentById(
      experimentId,
    );
    if (experiment != null && experiment.status == 'active') {
      await _updateCorrelations(experimentId);
    }
  }

  /// Get experiment with statistics
  Future<Map<String, dynamic>?> getExperimentWithStats(int experimentId) async {
    return await _database.experimentsDao.getExperimentStats(experimentId);
  }

  /// Get all experiments grouped by status
  Future<Map<String, List<Experiment>>> getExperimentsByStatus() async {
    final allExperiments = await _database.experimentsDao.getAllExperiments();

    final grouped = <String, List<Experiment>>{
      'active': [],
      'completed': [],
      'paused': [],
      'cancelled': [],
    };

    for (final experiment in allExperiments) {
      grouped[experiment.status]?.add(experiment);
    }

    return grouped;
  }

  /// Complete an experiment
  Future<bool> completeExperiment(int experimentId, DateTime endDate) async {
    final success = await _database.experimentsDao.completeExperiment(
      experimentId,
      endDate,
    );

    if (success) {
      // Final correlation calculation
      await _updateCorrelations(experimentId);
    }

    return success;
  }

  /// Get experiment insights and recommendations
  Future<Map<String, dynamic>> getExperimentInsights(int experimentId) async {
    final stats = await _database.experimentsDao.getExperimentStats(
      experimentId,
    );
    final correlations = await _database.experimentsDao
        .getExperimentCorrelations(experimentId);

    if (stats.isEmpty) return {};

    final insights = <String, dynamic>{
      'complianceInsight': _getComplianceInsight(stats['complianceRate']),
      'effectivenessInsight': _getEffectivenessInsight(correlations),
      'recommendations': _getRecommendations(stats, correlations),
      'significantChanges': _getSignificantChanges(correlations),
    };

    return insights;
  }

  /// Calculate baseline values for tracked metrics
  Future<void> _calculateBaselines(
    int experimentId,
    List<String> trackedMetrics,
    DateTime startDate,
  ) async {
    final baselineEndYmd = _dateToYmd(
      startDate.subtract(const Duration(days: 1)),
    );
    final baselineStartYmd = _dateToYmd(
      startDate.subtract(const Duration(days: 14)),
    ); // 2 weeks baseline

    for (final metric in trackedMetrics) {
      double? baselineValue;

      switch (metric.toLowerCase()) {
        case 'steps':
          final stepData = await _database.healthDao.getDailyStepsRange(
            baselineStartYmd,
            baselineEndYmd,
          );
          if (stepData.isNotEmpty) {
            baselineValue =
                stepData.map((d) => d.steps).reduce((a, b) => a + b) /
                stepData.length;
          }
          break;
        case 'active_energy':
          final energyData = await _database.healthDao.getActiveEnergyRange(
            baselineStartYmd,
            baselineEndYmd,
          );
          if (energyData.isNotEmpty) {
            baselineValue =
                energyData.map((d) => d.kcal).reduce((a, b) => a + b) /
                energyData.length;
          }
          break;
        case 'distance':
          final distanceData = await _database.healthDao.getDistanceRange(
            baselineStartYmd,
            baselineEndYmd,
          );
          if (distanceData.isNotEmpty) {
            baselineValue =
                distanceData.map((d) => d.meters).reduce((a, b) => a + b) /
                distanceData.length;
          }
          break;
      }

      if (baselineValue != null) {
        await _database.experimentsDao.updateCorrelation(
          experimentId: experimentId,
          metricName: metric,
          baselineValue: baselineValue,
          dataPoints: 14,
        );
      }
    }
  }

  /// Update correlations for an experiment
  Future<void> _updateCorrelations(int experimentId) async {
    final experiment = await _database.experimentsDao.getExperimentById(
      experimentId,
    );
    if (experiment == null || experiment.trackedMetrics == null) return;

    final trackedMetrics = List<String>.from(
      jsonDecode(experiment.trackedMetrics!),
    );
    final experimentStartYmd = _dateToYmd(experiment.startDate);
    final currentYmd = _dateToYmd(DateTime.now());

    for (final metric in trackedMetrics) {
      double? currentValue;
      int dataPoints = 0;

      switch (metric.toLowerCase()) {
        case 'steps':
          final stepData = await _database.healthDao.getDailyStepsRange(
            experimentStartYmd,
            currentYmd,
          );
          if (stepData.isNotEmpty) {
            currentValue =
                stepData.map((d) => d.steps).reduce((a, b) => a + b) /
                stepData.length;
            dataPoints = stepData.length;
          }
          break;
        case 'active_energy':
          final energyData = await _database.healthDao.getActiveEnergyRange(
            experimentStartYmd,
            currentYmd,
          );
          if (energyData.isNotEmpty) {
            currentValue =
                energyData.map((d) => d.kcal).reduce((a, b) => a + b) /
                energyData.length;
            dataPoints = energyData.length;
          }
          break;
        case 'distance':
          final distanceData = await _database.healthDao.getDistanceRange(
            experimentStartYmd,
            currentYmd,
          );
          if (distanceData.isNotEmpty) {
            currentValue =
                distanceData.map((d) => d.meters).reduce((a, b) => a + b) /
                distanceData.length;
            dataPoints = distanceData.length;
          }
          break;
      }

      if (currentValue != null) {
        // Get existing correlation to calculate percentage change
        final existingCorrelation = await _database.experimentsDao
            .getCorrelationForMetric(experimentId, metric);
        double? percentChange;

        if (existingCorrelation?.baselineValue != null &&
            existingCorrelation!.baselineValue! > 0) {
          percentChange =
              ((currentValue - existingCorrelation.baselineValue!) /
                  existingCorrelation.baselineValue!) *
              100;
        }

        await _database.experimentsDao.updateCorrelation(
          experimentId: experimentId,
          metricName: metric,
          currentValue: currentValue,
          percentChange: percentChange,
          dataPoints: dataPoints,
        );
      }
    }
  }

  /// Get compliance insight
  String _getComplianceInsight(double? complianceRate) {
    if (complianceRate == null) return 'No compliance data available';

    if (complianceRate >= 0.9) return 'Excellent compliance! Keep it up.';
    if (complianceRate >= 0.7)
      return 'Good compliance. Try to be more consistent.';
    if (complianceRate >= 0.5)
      return 'Moderate compliance. Consider setting reminders.';
    return 'Low compliance. Review your experiment plan and barriers.';
  }

  /// Get effectiveness insight
  String _getEffectivenessInsight(List<ExperimentCorrelation> correlations) {
    if (correlations.isEmpty) return 'Not enough data to assess effectiveness';

    final positiveChanges = correlations
        .where((c) => (c.percentChange ?? 0) > 5)
        .length;
    final negativeChanges = correlations
        .where((c) => (c.percentChange ?? 0) < -5)
        .length;

    if (positiveChanges > negativeChanges)
      return 'Showing positive effects on tracked metrics';
    if (negativeChanges > positiveChanges)
      return 'Some concerning changes in tracked metrics';
    return 'Mixed results - continue monitoring';
  }

  /// Get recommendations
  List<String> _getRecommendations(
    Map<String, dynamic> stats,
    List<ExperimentCorrelation> correlations,
  ) {
    final recommendations = <String>[];

    final complianceRate = stats['complianceRate'] as double?;
    if (complianceRate != null && complianceRate < 0.7) {
      recommendations.add('Set daily reminders to improve compliance');
    }

    final averageRating = stats['averageRating'] as double?;
    if (averageRating != null && averageRating < 5) {
      recommendations.add(
        'Consider adjusting dosage or timing based on low ratings',
      );
    }

    final negativeCorrelations = correlations.where(
      (c) => (c.percentChange ?? 0) < -10,
    );
    if (negativeCorrelations.isNotEmpty) {
      recommendations.add(
        'Monitor negative changes in ${negativeCorrelations.first.metricName}',
      );
    }

    return recommendations;
  }

  /// Get significant changes
  List<Map<String, dynamic>> _getSignificantChanges(
    List<ExperimentCorrelation> correlations,
  ) {
    return correlations
        .where((c) => (c.percentChange?.abs() ?? 0) > 10)
        .map(
          (c) => {
            'metric': c.metricName,
            'change': c.percentChange,
            'direction': (c.percentChange ?? 0) > 0 ? 'increase' : 'decrease',
          },
        )
        .toList();
  }

  /// Convert DateTime to YYYYMMDD integer
  int _dateToYmd(DateTime date) {
    return date.year * 10000 + date.month * 100 + date.day;
  }
}
