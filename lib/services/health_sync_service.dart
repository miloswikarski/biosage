import 'package:biosage/data/local/app_database.dart';
import 'package:biosage/services/health_service.dart';
import 'package:drift/drift.dart' as drift;
import 'package:health/health.dart' as health;

class HealthSyncService {
  final AppDatabase db;
  final HealthService healthSvc;

  HealthSyncService({required this.db, required this.healthSvc});

  int _ymd(DateTime d) => d.year * 10000 + d.month * 100 + d.day;

  Future<void> syncLastNDays(int days) async {
    final startLogId = await db.healthDao.insertSyncStart(DateTime.now());
    try {
      // Ensure permissions
      await healthSvc.requestReadPermissions();

      final now = DateTime.now();
      for (int i = 0; i < days; i++) {
        final day = DateTime(
          now.year,
          now.month,
          now.day,
        ).subtract(Duration(days: i));
        final from = day;
        final to = day.add(const Duration(days: 1));
        final ymd = _ymd(day);

        // Steps
        final steps = await healthSvc.getStepsInInterval(from, to) ?? 0;
        await db.healthDao.upsertDailySteps(ymd, steps);

        // Active energy (kcal)
        double kcal = 0;
        try {
          final energy = await _getNumericPoints(from, to, [
            health.HealthDataType.ACTIVE_ENERGY_BURNED,
          ]);
          for (final p in energy) {
            kcal += p.numericValue;
          }
        } catch (_) {}
        await db.healthDao.upsertActiveEnergy(ymd, kcal);

        // Distance (meters)
        double meters = 0;
        try {
          final dist = await _getNumericPoints(from, to, [
            health.HealthDataType.DISTANCE_WALKING_RUNNING,
            // health.HealthDataType.DISTANCE_CYCLING, // add later as needed
          ]);
          for (final p in dist) {
            meters += p.numericValue;
          }
        } catch (_) {}
        await db.healthDao.upsertDistance(ymd, meters);

        // HR samples
        try {
          final hrData = await healthSvc.rawHealth.getHealthDataFromTypes(
            startTime: from,
            endTime: to,
            types: const [health.HealthDataType.HEART_RATE],
          );
          final rows = <HrSamplesCompanion>[];
          for (final p in hrData) {
            final v = p.value;
            if (v is health.NumericHealthValue) {
              rows.add(
                HrSamplesCompanion.insert(
                  ts: p.dateFrom,
                  bpm: v.numericValue.toDouble(),
                  source: drift.Value<String?>(null),
                ),
              );
            }
          }
          await db.healthDao.insertHrSamplesBulk(rows);
        } catch (_) {}

        // Sleep sessions: sum SLEEP_ASLEEP as sessions
        try {
          final sleep = await healthSvc.rawHealth.getHealthDataFromTypes(
            startTime: from,
            endTime: to,
            types: const [health.HealthDataType.SLEEP_ASLEEP],
          );
          for (final p in sleep) {
            final dur = p.dateTo.difference(p.dateFrom).inSeconds;
            await db.healthDao.insertSleepSession(
              start: p.dateFrom,
              end: p.dateTo,
              asleepSeconds: dur,
              stage: 'ASLEEP',
            );
          }
        } catch (_) {}
      }

      await db.healthDao.updateSyncEnd(
        id: startLogId,
        endedAt: DateTime.now(),
        ok: true,
        message: 'ok',
      );
    } catch (e) {
      await db.healthDao.updateSyncEnd(
        id: startLogId,
        endedAt: DateTime.now(),
        ok: false,
        message: e.toString(),
      );
      rethrow;
    }
  }

  Future<List<health.NumericHealthValue>> _getNumericPoints(
    DateTime start,
    DateTime end,
    List<health.HealthDataType> types,
  ) async {
    final data = await healthSvc.rawHealth.getHealthDataFromTypes(
      startTime: start,
      endTime: end,
      types: types,
    );
    final out = <health.NumericHealthValue>[];
    for (final p in data) {
      final v = p.value;
      if (v is health.NumericHealthValue) out.add(v);
    }
    return out;
  }
}
