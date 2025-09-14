import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../data/local/app_database.dart';

/// Service for managing advanced health features configuration
class AdvancedFeaturesService {
  final AppDatabase _database;
  final FlutterSecureStorage _storage;

  AdvancedFeaturesService(this._database, {FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  // Feature IDs
  static const String healthkitWriteFeature = 'healthkit_write';
  static const String proactiveCollectionFeature = 'proactive_collection';
  static const String aiSpeechFeature = 'ai_speech';
  static const String goalTrackingFeature = 'goal_tracking';

  /// Check if a feature is enabled
  Future<bool> isFeatureEnabled(String featureId) async {
    try {
      final config = await (_database.select(
        _database.advancedFeatureConfigs,
      )..where((tbl) => tbl.featureId.equals(featureId))).getSingleOrNull();

      return config?.enabled ?? false;
    } catch (e) {
      return false;
    }
  }

  /// Enable a feature with optional configuration
  Future<void> enableFeature(
    String featureId, {
    Map<String, dynamic>? config,
  }) async {
    final now = DateTime.now();

    // Check if feature config already exists
    final existing = await (_database.select(
      _database.advancedFeatureConfigs,
    )..where((tbl) => tbl.featureId.equals(featureId))).getSingleOrNull();

    if (existing != null) {
      // Update existing record
      await (_database.update(
        _database.advancedFeatureConfigs,
      )..where((tbl) => tbl.featureId.equals(featureId))).write(
        AdvancedFeatureConfigsCompanion(
          enabled: const Value(true),
          config: config != null
              ? Value(jsonEncode(config))
              : const Value.absent(),
          enabledAt: existing.enabledAt == null
              ? Value(now)
              : const Value.absent(),
          lastUsedAt: Value(now),
          updatedAt: Value(now),
        ),
      );
    } else {
      // Insert new record
      await _database
          .into(_database.advancedFeatureConfigs)
          .insert(
            AdvancedFeatureConfigsCompanion.insert(
              featureId: featureId,
              enabled: const Value(true),
              config: config != null
                  ? Value(jsonEncode(config))
                  : const Value.absent(),
              enabledAt: Value(now),
              lastUsedAt: Value(now),
              updatedAt: Value(now),
            ),
          );
    }
  }

  /// Disable a feature
  Future<void> disableFeature(String featureId) async {
    await (_database.update(
      _database.advancedFeatureConfigs,
    )..where((tbl) => tbl.featureId.equals(featureId))).write(
      AdvancedFeatureConfigsCompanion(
        enabled: const Value(false),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  /// Get feature configuration
  Future<Map<String, dynamic>?> getFeatureConfig(String featureId) async {
    final config = await (_database.select(
      _database.advancedFeatureConfigs,
    )..where((tbl) => tbl.featureId.equals(featureId))).getSingleOrNull();

    if (config?.config != null) {
      try {
        return jsonDecode(config!.config!) as Map<String, dynamic>;
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  /// Update feature configuration
  Future<void> updateFeatureConfig(
    String featureId,
    Map<String, dynamic> config,
  ) async {
    await (_database.update(
      _database.advancedFeatureConfigs,
    )..where((tbl) => tbl.featureId.equals(featureId))).write(
      AdvancedFeatureConfigsCompanion(
        config: Value(jsonEncode(config)),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  /// Record feature usage
  Future<void> recordFeatureUsage(String featureId) async {
    await (_database.update(
      _database.advancedFeatureConfigs,
    )..where((tbl) => tbl.featureId.equals(featureId))).write(
      AdvancedFeatureConfigsCompanion(
        lastUsedAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  /// Get all enabled features
  Future<List<AdvancedFeatureConfig>> getEnabledFeatures() async {
    return await (_database.select(
      _database.advancedFeatureConfigs,
    )..where((tbl) => tbl.enabled.equals(true))).get();
  }

  /// Initialize default feature configurations
  Future<void> initializeDefaultConfigs() async {
    final defaultConfigs = [
      {
        'featureId': healthkitWriteFeature,
        'config': {
          'categories': [
            'weight',
            'blood_pressure',
            'blood_glucose',
            'hydration',
          ],
          'requireConfirmation': true,
          'syncToHealthKit': true,
        },
      },
      {
        'featureId': proactiveCollectionFeature,
        'config': {
          'maxPromptsPerDay': 3,
          'quietHours': {'start': 22, 'end': 7},
          'categories': ['weight', 'mood', 'energy', 'sleep_quality'],
          'smartTiming': true,
        },
      },
      {
        'featureId': aiSpeechFeature,
        'config': {
          'language': 'en-US',
          'medicalTerminologyMode': true,
          'confidenceThreshold': 0.8,
          'maxRecordingSeconds': 30,
        },
      },
      {
        'featureId': goalTrackingFeature,
        'config': {
          'defaultGoalTypes': ['steps', 'weight', 'sleep', 'exercise'],
          'reminderEnabled': true,
          'celebrateAchievements': true,
        },
      },
    ];

    for (final configData in defaultConfigs) {
      final existing =
          await (_database.select(_database.advancedFeatureConfigs)..where(
                (tbl) =>
                    tbl.featureId.equals(configData['featureId'] as String),
              ))
              .getSingleOrNull();

      if (existing == null) {
        await _database
            .into(_database.advancedFeatureConfigs)
            .insert(
              AdvancedFeatureConfigsCompanion.insert(
                featureId: configData['featureId'] as String,
                enabled: const Value(false), // Start disabled by default
                config: Value(jsonEncode(configData['config'])),
              ),
            );
      }
    }
  }

  /// Check if user has any advanced features enabled
  Future<bool> hasAnyAdvancedFeaturesEnabled() async {
    final enabledFeatures = await getEnabledFeatures();
    return enabledFeatures.isNotEmpty;
  }

  /// Get feature usage statistics
  Future<Map<String, dynamic>> getFeatureUsageStats() async {
    final allConfigs = await _database
        .select(_database.advancedFeatureConfigs)
        .get();

    final stats = <String, dynamic>{};
    for (final config in allConfigs) {
      stats[config.featureId] = {
        'enabled': config.enabled,
        'enabledAt': config.enabledAt?.toIso8601String(),
        'lastUsedAt': config.lastUsedAt?.toIso8601String(),
        'daysSinceEnabled': config.enabledAt != null
            ? DateTime.now().difference(config.enabledAt!).inDays
            : null,
        'daysSinceLastUsed': config.lastUsedAt != null
            ? DateTime.now().difference(config.lastUsedAt!).inDays
            : null,
      };
    }

    return stats;
  }

  /// Reset all feature configurations (for testing or troubleshooting)
  Future<void> resetAllFeatures() async {
    await _database.delete(_database.advancedFeatureConfigs).go();
    await initializeDefaultConfigs();
  }
}
