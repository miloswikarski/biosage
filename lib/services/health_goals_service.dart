import 'dart:convert';
import 'package:drift/drift.dart';
import '../data/local/app_database.dart';
import '../services/advanced_features_service.dart';

/// Service for managing health goals and tracking progress
class HealthGoalsService {
  final AppDatabase _database;
  final AdvancedFeaturesService _advancedFeatures;

  HealthGoalsService(this._database, this._advancedFeatures);

  /// Check if goal tracking is enabled
  Future<bool> get isEnabled async {
    return await _advancedFeatures.isFeatureEnabled(
      AdvancedFeaturesService.goalTrackingFeature,
    );
  }

  /// Create a new health goal
  Future<HealthGoal> createGoal({
    required String title,
    required String category,
    required String goalType,
    required double targetValue,
    DateTime? startDate,
    DateTime? endDate,
    String? description,
    String? targetUnit,
    String? priority,
  }) async {
    final goal = HealthGoalsCompanion(
      title: Value(title),
      description: Value(description),
      category: Value(category),
      goalType: Value(goalType),
      targetValue: Value(targetValue),
      targetUnit: Value(targetUnit),
      currentValue: const Value(0.0),
      startDate: Value(startDate ?? DateTime.now()),
      endDate: Value(endDate),
      status: const Value('active'),
      priority: Value(priority ?? 'medium'),
      createdAt: Value(DateTime.now()),
      updatedAt: Value(DateTime.now()),
    );

    final id = await _database.into(_database.healthGoals).insert(goal);
    return await getGoal(id);
  }

  /// Get a specific goal by ID
  Future<HealthGoal> getGoal(int id) async {
    return await (_database.select(
      _database.healthGoals,
    )..where((tbl) => tbl.id.equals(id))).getSingle();
  }

  /// Get all active goals
  Future<List<HealthGoal>> getActiveGoals() async {
    return await (_database.select(_database.healthGoals)
          ..where((tbl) => tbl.status.equals('active'))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.createdAt)]))
        .get();
  }

  /// Get goals by category
  Future<List<HealthGoal>> getGoalsByCategory(String category) async {
    return await (_database.select(_database.healthGoals)
          ..where((tbl) => tbl.category.equals(category))
          ..where((tbl) => tbl.status.equals('active'))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.createdAt)]))
        .get();
  }

  /// Update goal progress
  Future<void> updateGoalProgress(
    int goalId,
    double newValue, {
    String? source,
  }) async {
    final goal = await getGoal(goalId);
    final today = DateTime.now();
    final ymd = int.parse(
      '${today.year}${today.month.toString().padLeft(2, '0')}${today.day.toString().padLeft(2, '0')}',
    );

    // Update current value in goal
    await (_database.update(
      _database.healthGoals,
    )..where((tbl) => tbl.id.equals(goalId))).write(
      HealthGoalsCompanion(
        currentValue: Value(newValue),
        updatedAt: Value(DateTime.now()),
      ),
    );

    // Check if goal is achieved
    final achieved = _checkGoalAchievement(goal, newValue);

    // Record progress entry
    final progressEntry = GoalProgressEntriesCompanion(
      goalId: Value(goalId),
      ymd: Value(ymd),
      value: Value(newValue),
      achieved: Value(achieved),
      source: Value(source ?? 'manual'),
      createdAt: Value(DateTime.now()),
    );

    await _database
        .into(_database.goalProgressEntries)
        .insertOnConflictUpdate(progressEntry);

    // If goal is achieved, mark it as completed
    if (achieved && goal.goalType == 'target') {
      await (_database.update(_database.healthGoals)
            ..where((tbl) => tbl.id.equals(goalId)))
          .write(const HealthGoalsCompanion(status: Value('completed')));
    }
  }

  /// Check if a goal is achieved based on its type and target
  bool _checkGoalAchievement(HealthGoal goal, double currentValue) {
    final targetValue = goal.targetValue;
    if (targetValue == null) return false;

    switch (goal.goalType) {
      case 'minimum':
        return currentValue >= targetValue;
      case 'maximum':
        return currentValue <= targetValue;
      case 'exact':
        return (currentValue - targetValue).abs() < 0.01;
      case 'target':
        return currentValue >= targetValue;
      case 'range':
        // For range goals, use reminderConfig to store min/max values
        if (goal.reminderConfig != null) {
          try {
            final config = jsonDecode(goal.reminderConfig!);
            final min = config['min'] as double?;
            final max = config['max'] as double?;
            if (min != null && max != null) {
              return currentValue >= min && currentValue <= max;
            }
          } catch (e) {
            // Fallback to target value
            return currentValue >= targetValue;
          }
        }
        return currentValue >= targetValue;
      default:
        return currentValue >= targetValue;
    }
  }

  /// Get goal progress for a specific date range
  Future<List<GoalProgress>> getGoalProgress(
    int goalId, {
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    var query = _database.select(_database.goalProgressEntries)
      ..where((tbl) => tbl.goalId.equals(goalId));

    if (startDate != null) {
      final startYmd = int.parse(
        '${startDate.year}${startDate.month.toString().padLeft(2, '0')}${startDate.day.toString().padLeft(2, '0')}',
      );
      query = query..where((tbl) => tbl.ymd.isBiggerOrEqualValue(startYmd));
    }

    if (endDate != null) {
      final endYmd = int.parse(
        '${endDate.year}${endDate.month.toString().padLeft(2, '0')}${endDate.day.toString().padLeft(2, '0')}',
      );
      query = query..where((tbl) => tbl.ymd.isSmallerOrEqualValue(endYmd));
    }

    return await (query..orderBy([(tbl) => OrderingTerm.desc(tbl.ymd)])).get();
  }

  /// Get goal statistics
  Future<Map<String, dynamic>> getGoalStats(int goalId) async {
    final goal = await getGoal(goalId);
    final progress = await getGoalProgress(goalId);

    if (progress.isEmpty) {
      return {
        'total_entries': 0,
        'achievement_rate': 0.0,
        'current_streak': 0,
        'best_streak': 0,
        'average_value': 0.0,
      };
    }

    final totalEntries = progress.length;
    final achievedEntries = progress.where((p) => p.achieved).length;
    final achievementRate = achievedEntries / totalEntries;

    final values = progress.map((p) => p.value).toList();
    final averageValue = values.reduce((a, b) => a + b) / values.length;

    // Calculate streaks
    final streaks = _calculateStreaks(progress);

    return {
      'total_entries': totalEntries,
      'achievement_rate': achievementRate,
      'current_streak': streaks['current'],
      'best_streak': streaks['best'],
      'average_value': averageValue,
      'last_entry_date': progress.first.createdAt,
    };
  }

  /// Calculate achievement streaks
  Map<String, int> _calculateStreaks(List<GoalProgress> progress) {
    if (progress.isEmpty) return {'current': 0, 'best': 0};

    // Sort by date (most recent first)
    progress.sort((a, b) => b.ymd.compareTo(a.ymd));

    int currentStreak = 0;
    int bestStreak = 0;
    int tempStreak = 0;

    // Calculate current streak (from most recent)
    for (int i = 0; i < progress.length; i++) {
      if (progress[i].achieved) {
        if (i == 0) currentStreak++;
        tempStreak++;
      } else {
        if (i == 0) currentStreak = 0;
        if (tempStreak > bestStreak) bestStreak = tempStreak;
        tempStreak = 0;
      }
    }

    if (tempStreak > bestStreak) bestStreak = tempStreak;

    return {'current': currentStreak, 'best': bestStreak};
  }

  /// Get goals that need attention (no recent progress)
  Future<List<HealthGoal>> getGoalsNeedingAttention() async {
    final activeGoals = await getActiveGoals();
    final goalsNeedingAttention = <HealthGoal>[];

    for (final goal in activeGoals) {
      final recentProgress = await getGoalProgress(
        goal.id,
        startDate: DateTime.now().subtract(const Duration(days: 3)),
      );

      if (recentProgress.isEmpty) {
        goalsNeedingAttention.add(goal);
      }
    }

    return goalsNeedingAttention;
  }

  /// Create default health goals
  Future<void> createDefaultGoals() async {
    final existingGoals = await getActiveGoals();
    if (existingGoals.isNotEmpty) return; // Don't create if goals already exist

    // Default weight goal
    await createGoal(
      title: 'Maintain Healthy Weight',
      category: 'weight',
      goalType: 'range',
      targetValue: 70.0, // This would be personalized
      targetUnit: 'kg',
      description: 'Track weight regularly to maintain a healthy range',
    );

    // Default blood pressure goal
    await createGoal(
      title: 'Healthy Blood Pressure',
      category: 'blood_pressure',
      goalType: 'maximum',
      targetValue: 120.0, // Systolic
      targetUnit: 'mmHg',
      description: 'Keep systolic blood pressure under 120 mmHg',
    );

    // Default hydration goal
    await createGoal(
      title: 'Daily Hydration',
      category: 'hydration',
      goalType: 'minimum',
      targetValue: 2.0,
      targetUnit: 'L',
      description: 'Drink at least 2 liters of water daily',
    );
  }

  /// Delete a goal
  Future<void> deleteGoal(int goalId) async {
    // Delete progress entries first
    await (_database.delete(
      _database.goalProgressEntries,
    )..where((tbl) => tbl.goalId.equals(goalId))).go();

    // Delete the goal
    await (_database.delete(
      _database.healthGoals,
    )..where((tbl) => tbl.id.equals(goalId))).go();
  }

  /// Archive a goal (mark as inactive)
  Future<void> archiveGoal(int goalId) async {
    await (_database.update(
      _database.healthGoals,
    )..where((tbl) => tbl.id.equals(goalId))).write(
      HealthGoalsCompanion(
        status: const Value('archived'),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  /// Get goal categories with counts
  Future<Map<String, int>> getGoalCategoryCounts() async {
    final goals = await getActiveGoals();
    final categoryCounts = <String, int>{};

    for (final goal in goals) {
      categoryCounts[goal.category] = (categoryCounts[goal.category] ?? 0) + 1;
    }

    return categoryCounts;
  }

  /// Update an existing goal
  Future<void> updateGoal(
    int goalId, {
    String? title,
    String? description,
    double? targetValue,
    String? targetUnit,
    DateTime? endDate,
    String? priority,
  }) async {
    final updates = HealthGoalsCompanion(
      title: title != null ? Value(title) : const Value.absent(),
      description: description != null
          ? Value(description)
          : const Value.absent(),
      targetValue: targetValue != null
          ? Value(targetValue)
          : const Value.absent(),
      targetUnit: targetUnit != null ? Value(targetUnit) : const Value.absent(),
      endDate: endDate != null ? Value(endDate) : const Value.absent(),
      priority: priority != null ? Value(priority) : const Value.absent(),
      updatedAt: Value(DateTime.now()),
    );

    await (_database.update(
      _database.healthGoals,
    )..where((tbl) => tbl.id.equals(goalId))).write(updates);
  }
}
