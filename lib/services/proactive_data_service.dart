import 'dart:convert';
import 'package:drift/drift.dart';
import '../data/local/app_database.dart';
import '../services/advanced_features_service.dart';

/// Service for proactive health data collection
class ProactiveDataService {
  final AppDatabase _database;
  final AdvancedFeaturesService _advancedFeatures;

  ProactiveDataService(this._database, this._advancedFeatures);

  /// Check if proactive data collection is enabled
  Future<bool> get isEnabled async {
    return await _advancedFeatures.isFeatureEnabled(
      AdvancedFeaturesService.proactiveCollectionFeature,
    );
  }

  /// Get enabled data categories for proactive collection
  Future<List<String>> getEnabledCategories() async {
    final prompts = await (_database.select(
      _database.dataCollectionPrompts,
    )..where((tbl) => tbl.enabled.equals(true))).get();

    return prompts.map((p) => p.category).toList();
  }

  /// Initialize default prompt categories
  Future<void> initializeDefaultCategories() async {
    final existingPrompts = await _database
        .select(_database.dataCollectionPrompts)
        .get();
    if (existingPrompts.isNotEmpty) return;

    final defaultCategories = [
      'weight',
      'blood_pressure',
      'blood_glucose',
      'hydration',
      'sleep',
      'exercise',
      'mood',
      'medication',
    ];

    for (final category in defaultCategories) {
      final prompt = DataCollectionPromptsCompanion(
        category: Value(category),
        enabled: Value(['weight', 'blood_pressure'].contains(category)),
        frequency: const Value('smart'),
        createdAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
      );

      await _database.into(_database.dataCollectionPrompts).insert(prompt);
    }
  }

  /// Get categories that need attention (haven't been updated recently)
  Future<List<String>> getCategoriesNeedingAttention() async {
    if (!await isEnabled) return [];

    final enabledPrompts = await (_database.select(
      _database.dataCollectionPrompts,
    )..where((tbl) => tbl.enabled.equals(true))).get();

    final categoriesNeedingAttention = <String>[];
    final now = DateTime.now();

    for (final prompt in enabledPrompts) {
      // Check if it's been more than the frequency period since last prompt
      if (prompt.lastPromptedAt == null ||
          _shouldPromptBasedOnFrequency(
            prompt.lastPromptedAt!,
            prompt.frequency,
            now,
          )) {
        categoriesNeedingAttention.add(prompt.category);
      }
    }

    return categoriesNeedingAttention.take(3).toList();
  }

  /// Check if we should prompt based on frequency
  bool _shouldPromptBasedOnFrequency(
    DateTime lastPrompted,
    String frequency,
    DateTime now,
  ) {
    final daysSinceLastPrompt = now.difference(lastPrompted).inDays;

    switch (frequency) {
      case 'daily':
        return daysSinceLastPrompt >= 1;
      case 'weekly':
        return daysSinceLastPrompt >= 7;
      case 'bi_weekly':
        return daysSinceLastPrompt >= 14;
      case 'monthly':
        return daysSinceLastPrompt >= 30;
      case 'smart':
        // Smart frequency: more frequent if user hasn't entered data recently
        return daysSinceLastPrompt >= 3;
      default:
        return daysSinceLastPrompt >= 7;
    }
  }

  /// Update category configuration
  Future<void> updateCategoryConfig(String category, {
    bool? enabled,
    String? frequency,
    List<int>? preferredTimes,
  }) async {
    final existingPrompt = await (_database.select(_database.dataCollectionPrompts)
      ..where((tbl) => tbl.category.equals(category))).getSingleOrNull();

    if (existingPrompt != null) {
      // Update existing
      final updates = DataCollectionPromptsCompanion(
        enabled: enabled != null ? Value(enabled) : const Value.absent(),
        frequency: frequency != null ? Value(frequency) : const Value.absent(),
        preferredTimes: preferredTimes != null 
            ? Value(jsonEncode(preferredTimes)) 
            : const Value.absent(),
        updatedAt: Value(DateTime.now()),
      );

      await (_database.update(_database.dataCollectionPrompts)
        ..where((tbl) => tbl.id.equals(existingPrompt.id))).write(updates);
    } else {
      // Create new
      final prompt = DataCollectionPromptsCompanion(
        category: Value(category),
        enabled: Value(enabled ?? true),
        frequency: Value(frequency ?? 'smart'),
        preferredTimes: preferredTimes != null 
            ? Value(jsonEncode(preferredTimes)) 
            : const Value.absent(),
        createdAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
      );

      await _database.into(_database.dataCollectionPrompts).insert(prompt);
    }
  }

  /// Mark that a category was prompted
  Future<void> markCategoryPrompted(String category) async {
    final prompt = await (_database.select(_database.dataCollectionPrompts)
      ..where((tbl) => tbl.category.equals(category))).getSingleOrNull();

    if (prompt != null) {
      await (_database.update(_database.dataCollectionPrompts)
        ..where((tbl) => tbl.id.equals(prompt.id))).write(
        DataCollectionPromptsCompanion(
          lastPromptedAt: Value(DateTime.now()),
          updatedAt: Value(DateTime.now()),
        ),
      );
    }
  }

  /// Mark that data was entered for a category
  Future<void> markDataEntered(String category) async {
    final prompt = await (_database.select(_database.dataCollectionPrompts)
      ..where((tbl) => tbl.category.equals(category))).getSingleOrNull();

    if (prompt != null) {
      await (_database.update(_database.dataCollectionPrompts)
        ..where((tbl) => tbl.id.equals(prompt.id))).write(
        DataCollectionPromptsCompanion(
          lastDataEntryAt: Value(DateTime.now()),
          dismissCount: const Value(0), // Reset dismiss count on data entry
          updatedAt: Value(DateTime.now()),
        ),
      );
    }
  }

  /// Mark that a prompt was dismissed
  Future<void> markPromptDismissed(String category) async {
    final prompt = await (_database.select(_database.dataCollectionPrompts)
      ..where((tbl) => tbl.category.equals(category))).getSingleOrNull();

    if (prompt != null) {
      await (_database.update(_database.dataCollectionPrompts)
        ..where((tbl) => tbl.id.equals(prompt.id))).write(
        DataCollectionPromptsCompanion(
          dismissCount: Value(prompt.dismissCount + 1),
          lastPromptedAt: Value(DateTime.now()),
          updatedAt: Value(DateTime.now()),
        ),
      );
    }
  }

  /// Get prompt statistics
  Future<Map<String, dynamic>> getPromptStats() async {
    final allPrompts = await _database.select(_database.dataCollectionPrompts).get();
    final enabledPrompts = allPrompts.where((p) => p.enabled).toList();
    
    final totalDismissals = allPrompts.fold<int>(0, (sum, p) => sum + p.dismissCount);
    final totalPrompts = allPrompts.length;
    final enabledCount = enabledPrompts.length;
    
    return {
      'total_categories': totalPrompts,
      'enabled_categories': enabledCount,
      'total_dismissals': totalDismissals,
      'categories_with_recent_data': allPrompts
          .where((p) => p.lastDataEntryAt != null &&
                       DateTime.now().difference(p.lastDataEntryAt!).inDays < 7)
          .length,
    };
  }
}
