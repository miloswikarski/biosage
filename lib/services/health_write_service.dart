import 'package:drift/drift.dart';
import 'package:health/health.dart' as health;
import '../data/local/app_database.dart';
import 'advanced_features_service.dart';

/// Service for writing health data to HealthKit/Health Connect
/// This is a separate service to keep write operations modular and optional
class HealthWriteService {
  final health.Health _health = health.Health();
  final AppDatabase _database;
  final AdvancedFeaturesService _advancedFeatures;

  // Prevent concurrent permission requests
  static bool _isRequestingPermissions = false;

  HealthWriteService(this._database, this._advancedFeatures);

  /// Request write permissions for health data
  Future<bool> requestWritePermissions() async {
    // Prevent concurrent permission requests
    if (_isRequestingPermissions) {
      // Wait for existing request to complete
      while (_isRequestingPermissions) {
        await Future.delayed(const Duration(milliseconds: 100));
      }
      // Check if permissions were granted by the previous request
      return await _hasWritePermission(health.HealthDataType.WEIGHT);
    }

    _isRequestingPermissions = true;

    try {
      // Get default categories for permission request
      final categories = [
        'weight',
        'blood_pressure',
        'blood_glucose',
        'hydration',
      ];

      final types = <health.HealthDataType>[];
      final permissions = <health.HealthDataAccess>[];

      // Add write permissions based on enabled categories
      for (final category in categories) {
        switch (category) {
          case 'weight':
            types.add(health.HealthDataType.WEIGHT);
            permissions.add(health.HealthDataAccess.WRITE);
            break;
          case 'blood_pressure':
            types.addAll([
              health.HealthDataType.BLOOD_PRESSURE_SYSTOLIC,
              health.HealthDataType.BLOOD_PRESSURE_DIASTOLIC,
            ]);
            permissions.addAll([
              health.HealthDataAccess.WRITE,
              health.HealthDataAccess.WRITE,
            ]);
            break;
          case 'blood_glucose':
            types.add(health.HealthDataType.BLOOD_GLUCOSE);
            permissions.add(health.HealthDataAccess.WRITE);
            break;
          case 'hydration':
            types.add(health.HealthDataType.WATER);
            permissions.add(health.HealthDataAccess.WRITE);
            break;
          case 'heart_rate':
            types.add(health.HealthDataType.HEART_RATE);
            permissions.add(health.HealthDataAccess.WRITE);
            break;
          case 'steps':
            types.add(health.HealthDataType.STEPS);
            permissions.add(health.HealthDataAccess.WRITE);
            break;
          case 'body_temperature':
            types.add(health.HealthDataType.BODY_TEMPERATURE);
            permissions.add(health.HealthDataAccess.WRITE);
            break;
          case 'sleep':
            types.addAll([
              health.HealthDataType.SLEEP_ASLEEP,
              health.HealthDataType.SLEEP_AWAKE,
              health.HealthDataType.SLEEP_IN_BED,
            ]);
            permissions.addAll([
              health.HealthDataAccess.WRITE,
              health.HealthDataAccess.WRITE,
              health.HealthDataAccess.WRITE,
            ]);
            break;
        }
      }

      if (types.isEmpty) return false;

      final granted = await _health.requestAuthorization(
        types,
        permissions: permissions,
      );
      if (granted) {
        await _advancedFeatures.recordFeatureUsage(
          AdvancedFeaturesService.healthkitWriteFeature,
        );
      }
      return granted;
    } catch (e) {
      print('Error requesting write permissions: $e');
      return false;
    } finally {
      _isRequestingPermissions = false;
    }
  }

  /// Write weight data to HealthKit/Health Connect
  Future<bool> writeWeight(double weightKg, {DateTime? timestamp}) async {
    if (!await _isWriteEnabledForCategory('weight')) return false;

    // Request write permissions if not already granted
    if (!await _hasWritePermission(health.HealthDataType.WEIGHT)) {
      final granted = await requestWritePermissions();
      if (!granted) return false;
    }

    try {
      final success = await _health.writeHealthData(
        value: weightKg,
        type: health.HealthDataType.WEIGHT,
        startTime: timestamp ?? DateTime.now(),
        endTime: timestamp ?? DateTime.now(),
      );

      if (success) {
        // Also store in local database
        await _storeWeightLocally(weightKg, timestamp ?? DateTime.now());
        await _advancedFeatures.recordFeatureUsage(
          AdvancedFeaturesService.healthkitWriteFeature,
        );
      }

      return success;
    } catch (e) {
      print('Error writing weight data: $e');
      return false;
    }
  }

  /// Write blood pressure data to HealthKit/Health Connect
  Future<bool> writeBloodPressure(
    int systolic,
    int diastolic, {
    DateTime? timestamp,
  }) async {
    if (!await _isWriteEnabledForCategory('blood_pressure')) return false;

    // Request write permissions if not already granted
    if (!await _hasWritePermission(
      health.HealthDataType.BLOOD_PRESSURE_SYSTOLIC,
    )) {
      final granted = await requestWritePermissions();
      if (!granted) return false;
    }

    try {
      final time = timestamp ?? DateTime.now();

      // Write systolic
      final systolicSuccess = await _health.writeHealthData(
        value: systolic.toDouble(),
        type: health.HealthDataType.BLOOD_PRESSURE_SYSTOLIC,
        startTime: time,
        endTime: time,
      );

      // Write diastolic
      final diastolicSuccess = await _health.writeHealthData(
        value: diastolic.toDouble(),
        type: health.HealthDataType.BLOOD_PRESSURE_DIASTOLIC,
        startTime: time,
        endTime: time,
      );

      final success = systolicSuccess && diastolicSuccess;

      if (success) {
        // Also store in local database
        await _storeBloodPressureLocally(systolic, diastolic, time);
        await _advancedFeatures.recordFeatureUsage(
          AdvancedFeaturesService.healthkitWriteFeature,
        );
      }

      return success;
    } catch (e) {
      print('Error writing blood pressure data: $e');
      return false;
    }
  }

  /// Write blood glucose data to HealthKit/Health Connect
  Future<bool> writeBloodGlucose(
    double glucoseMmolL, {
    DateTime? timestamp,
  }) async {
    if (!await _isWriteEnabledForCategory('blood_glucose')) return false;

    try {
      final success = await _health.writeHealthData(
        value: glucoseMmolL,
        type: health.HealthDataType.BLOOD_GLUCOSE,
        startTime: timestamp ?? DateTime.now(),
        endTime: timestamp ?? DateTime.now(),
      );

      if (success) {
        // Also store in local database
        await _storeBloodGlucoseLocally(
          glucoseMmolL,
          timestamp ?? DateTime.now(),
        );
        await _advancedFeatures.recordFeatureUsage(
          AdvancedFeaturesService.healthkitWriteFeature,
        );
      }

      return success;
    } catch (e) {
      print('Error writing blood glucose data: $e');
      return false;
    }
  }

  /// Write hydration data to HealthKit/Health Connect
  Future<bool> writeHydration(double waterLiters, {DateTime? timestamp}) async {
    if (!await _isWriteEnabledForCategory('hydration')) return false;

    try {
      final success = await _health.writeHealthData(
        value: waterLiters,
        type: health.HealthDataType.WATER,
        startTime: timestamp ?? DateTime.now(),
        endTime: timestamp ?? DateTime.now(),
      );

      if (success) {
        await _advancedFeatures.recordFeatureUsage(
          AdvancedFeaturesService.healthkitWriteFeature,
        );
      }

      return success;
    } catch (e) {
      print('Error writing hydration data: $e');
      return false;
    }
  }

  /// Check if write is enabled for a specific category
  Future<bool> _isWriteEnabledForCategory(String category) async {
    if (!await _advancedFeatures.isFeatureEnabled(
      AdvancedFeaturesService.healthkitWriteFeature,
    )) {
      return false;
    }

    final config = await _advancedFeatures.getFeatureConfig(
      AdvancedFeaturesService.healthkitWriteFeature,
    );
    final categories = config?['categories'] as List<dynamic>? ?? [];

    return categories.contains(category);
  }

  /// Check if we have write permission for a specific health data type
  Future<bool> _hasWritePermission(health.HealthDataType dataType) async {
    try {
      final hasPermission = await _health.hasPermissions(
        [dataType],
        permissions: [health.HealthDataAccess.WRITE],
      );
      return hasPermission ?? false;
    } catch (e) {
      // If we can't check permissions, assume we don't have them
      return false;
    }
  }

  /// Store weight data locally
  Future<void> _storeWeightLocally(double weightKg, DateTime timestamp) async {
    final ymd = int.parse(
      timestamp.toIso8601String().substring(0, 10).replaceAll('-', ''),
    );
    await _database
        .into(_database.bodyMetrics)
        .insertOnConflictUpdate(
          BodyMetricsCompanion.insert(
            ymd: Value(ymd),
            weight: Value(weightKg),
            source: const Value('manual_entry'),
          ),
        );
  }

  /// Store blood pressure data locally
  Future<void> _storeBloodPressureLocally(
    int systolic,
    int diastolic,
    DateTime timestamp,
  ) async {
    await _database
        .into(_database.bloodPressure)
        .insertOnConflictUpdate(
          BloodPressureCompanion.insert(
            ts: timestamp,
            systolic: systolic.toDouble(),
            diastolic: diastolic.toDouble(),
            source: const Value('manual_entry'),
          ),
        );
  }

  /// Store blood glucose data locally
  Future<void> _storeBloodGlucoseLocally(
    double glucoseMmolL,
    DateTime timestamp,
  ) async {
    await _database
        .into(_database.bloodGlucose)
        .insertOnConflictUpdate(
          BloodGlucoseCompanion.insert(
            ts: timestamp,
            glucose: glucoseMmolL,
            source: const Value('manual_entry'),
          ),
        );
  }
}
