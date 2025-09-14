import 'dart:ui';
import 'package:biosage/data/local/app_database.dart';
import 'package:biosage/services/health_service.dart';
import 'package:biosage/services/health_sync_service.dart';
import 'package:workmanager/workmanager.dart';
import 'package:drift/native.dart';

class BackgroundSyncService {
  static const String _taskName = 'healthSync';
  static const String _isolatePortName = 'healthSyncPort';

  static void initialize() {
    Workmanager().initialize(callbackDispatcher);
  }

  static Future<void> schedulePeriodicSync() async {
    await Workmanager().registerPeriodicTask(
      _taskName,
      _taskName,
      frequency: const Duration(hours: 6), // Sync every 6 hours
      constraints: Constraints(
        networkType: NetworkType.unmetered,
        requiresBatteryNotLow: true,
        requiresCharging: false,
        requiresDeviceIdle: false,
        requiresStorageNotLow: false,
      ),
    );
  }

  static Future<void> cancelPeriodicSync() async {
    await Workmanager().cancelByUniqueName(_taskName);
  }

  static Future<void> runOneTimeSync() async {
    await Workmanager().registerOneOffTask(
      '${_taskName}_oneoff',
      _taskName,
      constraints: Constraints(
        networkType: NetworkType.unmetered,
        requiresBatteryNotLow: false,
        requiresCharging: false,
        requiresDeviceIdle: false,
        requiresStorageNotLow: false,
      ),
    );
  }
}

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    try {
      // Create isolated instances for background execution
      // Note: In background isolates, we need a separate database instance
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      final healthService = HealthService();
      final syncService = HealthSyncService(db: db, healthSvc: healthService);

      // Sync last 3 days in background (lighter than 7 days)
      await syncService.syncLastNDays(3);

      // Send completion signal to main isolate if port is available
      final port = IsolateNameServer.lookupPortByName(
        BackgroundSyncService._isolatePortName,
      );
      port?.send({
        'status': 'completed',
        'timestamp': DateTime.now().toIso8601String(),
      });

      return Future.value(true);
    } catch (e) {
      // Send error signal to main isolate if port is available
      final port = IsolateNameServer.lookupPortByName(
        BackgroundSyncService._isolatePortName,
      );
      port?.send({'status': 'error', 'error': e.toString()});

      return Future.value(false);
    }
  });
}
