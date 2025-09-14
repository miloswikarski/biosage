import 'package:health/health.dart' as health;

class HealthService {
  final health.Health _health = health.Health();

  health.Health get rawHealth => _health;

  Future<bool> requestReadPermissions() async {
    final allTypes = <health.HealthDataType>[
      // Basic activity
      health.HealthDataType.STEPS,
      health.HealthDataType.ACTIVE_ENERGY_BURNED,
      health.HealthDataType.DISTANCE_WALKING_RUNNING,
      health.HealthDataType.FLIGHTS_CLIMBED,
      health.HealthDataType.EXERCISE_TIME,

      // Heart rate and cardiovascular
      health.HealthDataType.HEART_RATE,
      health.HealthDataType.RESTING_HEART_RATE,
      health.HealthDataType.WALKING_HEART_RATE,
      health.HealthDataType.HEART_RATE_VARIABILITY_SDNN,
      // Note: HEART_RATE_VARIABILITY_RMSSD may not be supported on all platforms
      health.HealthDataType.BLOOD_PRESSURE_SYSTOLIC,
      health.HealthDataType.BLOOD_PRESSURE_DIASTOLIC,

      // Sleep
      health.HealthDataType.SLEEP_ASLEEP,
      health.HealthDataType.SLEEP_AWAKE,
      health.HealthDataType.SLEEP_DEEP,
      health.HealthDataType.SLEEP_LIGHT,
      health.HealthDataType.SLEEP_REM,

      // Body composition
      health.HealthDataType.WEIGHT,
      health.HealthDataType.HEIGHT,
      health.HealthDataType.BODY_FAT_PERCENTAGE,
      health.HealthDataType.BODY_MASS_INDEX,
      health.HealthDataType.LEAN_BODY_MASS,
      // Note: BODY_WATER_MASS may not be supported on all platforms
      health.HealthDataType.WAIST_CIRCUMFERENCE,

      // Respiratory and vitals
      health.HealthDataType.BLOOD_OXYGEN,
      health.HealthDataType.RESPIRATORY_RATE,
      health.HealthDataType.BODY_TEMPERATURE,

      // Metabolic
      health.HealthDataType.BLOOD_GLUCOSE,

      // Nutrition
      health.HealthDataType.WATER,
      health.HealthDataType.NUTRITION,

      // Mental health
      health.HealthDataType.MINDFULNESS,
      health.HealthDataType.HEADACHE_NOT_PRESENT,
      health.HealthDataType.HEADACHE_MILD,
      health.HealthDataType.HEADACHE_MODERATE,
      health.HealthDataType.HEADACHE_SEVERE,

      // Fitness
      health.HealthDataType.WALKING_SPEED,
      health.HealthDataType.WORKOUT,
    ];

    // Filter out potentially unsupported types to avoid warnings
    final supportedTypes = <health.HealthDataType>[];
    for (final type in allTypes) {
      try {
        // Test if the type is supported by attempting to check permissions
        await _health.hasPermissions([type]);
        supportedTypes.add(type);
      } catch (e) {
        // Skip unsupported types silently
        print('Skipping unsupported health data type: $type');
      }
    }

    if (supportedTypes.isEmpty) return false;

    final permissions = supportedTypes
        .map((_) => health.HealthDataAccess.READ)
        .toList(growable: false);

    try {
      final ok = await _health.requestAuthorization(
        supportedTypes,
        permissions: permissions,
      );
      return ok;
    } catch (_) {
      return false;
    }
  }

  Future<bool> requestWritePermissions() async {
    final types = <health.HealthDataType>[
      // Basic metrics that users commonly want to write
      health.HealthDataType.WEIGHT,
      health.HealthDataType.HEIGHT,
      health.HealthDataType.BODY_FAT_PERCENTAGE,
      health.HealthDataType.BODY_MASS_INDEX,

      // Vitals
      health.HealthDataType.BLOOD_PRESSURE_SYSTOLIC,
      health.HealthDataType.BLOOD_PRESSURE_DIASTOLIC,
      health.HealthDataType.HEART_RATE,
      health.HealthDataType.RESTING_HEART_RATE,

      // Blood metrics
      health.HealthDataType.BLOOD_GLUCOSE,
      health.HealthDataType.BLOOD_OXYGEN,

      // Nutrition
      health.HealthDataType.WATER,

      // Mental health
      health.HealthDataType.MINDFULNESS,
    ];

    final permissions = types
        .map((_) => health.HealthDataAccess.WRITE)
        .toList(growable: false);

    try {
      final ok = await _health.requestAuthorization(
        types,
        permissions: permissions,
      );
      return ok;
    } catch (_) {
      return false;
    }
  }

  Future<int?> getTodaySteps() async {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    final end = now;
    return getStepsInInterval(start, end);
  }

  Future<int?> getStepsInInterval(DateTime start, DateTime end) async {
    // Try fast path if available
    try {
      final total = await _health.getTotalStepsInInterval(start, end);
      if (total != null) return total;
    } catch (_) {
      // fall back below
    }

    // Fallback: sum STEPS datapoints
    try {
      final data = await _health.getHealthDataFromTypes(
        startTime: start,
        endTime: end,
        types: const [health.HealthDataType.STEPS],
      );
      int sum = 0;
      for (final p in data) {
        final v = p.value;
        if (v is health.NumericHealthValue) {
          sum += v.numericValue.toInt();
        }
      }
      return sum;
    } catch (_) {
      return null;
    }
  }

  Future<double?> getTodayAvgHeartRate() async {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    final end = now;

    try {
      final data = await _health.getHealthDataFromTypes(
        startTime: start,
        endTime: end,
        types: const [health.HealthDataType.HEART_RATE],
      );
      double sum = 0;
      int n = 0;
      for (final p in data) {
        final v = p.value;
        if (v is health.NumericHealthValue) {
          sum += v.numericValue.toDouble();
          n += 1;
        }
      }
      if (n == 0) return null;
      return sum / n;
    } catch (_) {
      return null;
    }
  }

  // Body composition methods
  Future<double?> getLatestWeight() async {
    return _getLatestNumericValue(health.HealthDataType.WEIGHT);
  }

  Future<double?> getLatestHeight() async {
    return _getLatestNumericValue(health.HealthDataType.HEIGHT);
  }

  Future<double?> getLatestBodyFatPercentage() async {
    return _getLatestNumericValue(health.HealthDataType.BODY_FAT_PERCENTAGE);
  }

  Future<double?> getLatestBMI() async {
    return _getLatestNumericValue(health.HealthDataType.BODY_MASS_INDEX);
  }

  // Cardiovascular methods
  Future<int?> getLatestRestingHeartRate() async {
    final value = await _getLatestNumericValue(
      health.HealthDataType.RESTING_HEART_RATE,
    );
    return value?.toInt();
  }

  Future<List<Map<String, dynamic>>> getBloodPressureInInterval(
    DateTime start,
    DateTime end,
  ) async {
    try {
      final systolicData = await _health.getHealthDataFromTypes(
        startTime: start,
        endTime: end,
        types: const [health.HealthDataType.BLOOD_PRESSURE_SYSTOLIC],
      );

      final diastolicData = await _health.getHealthDataFromTypes(
        startTime: start,
        endTime: end,
        types: const [health.HealthDataType.BLOOD_PRESSURE_DIASTOLIC],
      );

      // Group by timestamp
      final Map<DateTime, Map<String, double>> readings = {};

      for (final point in systolicData) {
        final value = point.value;
        if (value is health.NumericHealthValue) {
          readings[point.dateFrom] ??= {};
          readings[point.dateFrom]!['systolic'] = value.numericValue.toDouble();
        }
      }

      for (final point in diastolicData) {
        final value = point.value;
        if (value is health.NumericHealthValue) {
          readings[point.dateFrom] ??= {};
          readings[point.dateFrom]!['diastolic'] = value.numericValue
              .toDouble();
        }
      }

      return readings.entries
          .where(
            (entry) =>
                entry.value.containsKey('systolic') &&
                entry.value.containsKey('diastolic'),
          )
          .map(
            (entry) => {
              'timestamp': entry.key,
              'systolic': entry.value['systolic']!,
              'diastolic': entry.value['diastolic']!,
            },
          )
          .toList();
    } catch (_) {
      return [];
    }
  }

  // Respiratory methods
  Future<double?> getLatestBloodOxygen() async {
    return _getLatestNumericValue(health.HealthDataType.BLOOD_OXYGEN);
  }

  Future<double?> getLatestRespiratoryRate() async {
    return _getLatestNumericValue(health.HealthDataType.RESPIRATORY_RATE);
  }

  // Metabolic methods
  Future<List<Map<String, dynamic>>> getBloodGlucoseInInterval(
    DateTime start,
    DateTime end,
  ) async {
    try {
      final data = await _health.getHealthDataFromTypes(
        startTime: start,
        endTime: end,
        types: const [health.HealthDataType.BLOOD_GLUCOSE],
      );

      return data
          .map((point) {
            final value = point.value;
            if (value is health.NumericHealthValue) {
              return {
                'timestamp': point.dateFrom,
                'glucose': value.numericValue.toDouble(),
              };
            }
            return null;
          })
          .where((item) => item != null)
          .cast<Map<String, dynamic>>()
          .toList();
    } catch (_) {
      return [];
    }
  }

  // Fitness methods
  Future<double?> getLatestWalkingSpeed() async {
    return _getLatestNumericValue(health.HealthDataType.WALKING_SPEED);
  }

  Future<int?> getFlightsClimbedInInterval(DateTime start, DateTime end) async {
    try {
      final data = await _health.getHealthDataFromTypes(
        startTime: start,
        endTime: end,
        types: const [health.HealthDataType.FLIGHTS_CLIMBED],
      );

      int total = 0;
      for (final point in data) {
        final value = point.value;
        if (value is health.NumericHealthValue) {
          total += value.numericValue.toInt();
        }
      }
      return total;
    } catch (_) {
      return null;
    }
  }

  // Helper method to get latest numeric value
  Future<double?> _getLatestNumericValue(health.HealthDataType type) async {
    try {
      final now = DateTime.now();
      final start = now.subtract(const Duration(days: 30)); // Look back 30 days

      final data = await _health.getHealthDataFromTypes(
        startTime: start,
        endTime: now,
        types: [type],
      );

      if (data.isEmpty) return null;

      // Sort by date and get the most recent
      data.sort((a, b) => b.dateFrom.compareTo(a.dateFrom));
      final latest = data.first;

      final value = latest.value;
      if (value is health.NumericHealthValue) {
        return value.numericValue.toDouble();
      }

      return null;
    } catch (_) {
      return null;
    }
  }

  // Profile data methods
  /// Get user profile summary with available health data
  /// Note: Biological sex and date of birth are not directly available from HealthKit/Health Connect
  /// These would need to be stored separately in the app's database
  Future<Map<String, dynamic>> getHealthProfile() async {
    final profile = <String, dynamic>{};

    // Add latest body metrics that are available from health platforms
    final weight = await getLatestWeight();
    if (weight != null) profile['weight'] = weight;

    final height = await getLatestHeight();
    if (height != null) profile['height'] = height;

    final bmi = await getLatestBMI();
    if (bmi != null) profile['bmi'] = bmi;

    final bodyFat = await getLatestBodyFatPercentage();
    if (bodyFat != null) profile['bodyFatPercentage'] = bodyFat;

    final restingHR = await getLatestRestingHeartRate();
    if (restingHR != null) profile['restingHeartRate'] = restingHR;

    return profile;
  }
}
