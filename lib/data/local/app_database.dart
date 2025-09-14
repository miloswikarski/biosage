import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables.dart';
import 'daos/experiments_dao.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Supplements,
    Experiments,
    ExperimentLogs,
    ExperimentCorrelations,
    UserProfiles,
    HealthSyncs,
    DailySteps,
    ActiveEnergyDaily,
    DistanceDaily,
    HrSamples,
    SleepSessions,
    BodyMetrics,
    BloodPressure,
    BloodGlucose,
    RespiratoryMetrics,
    BodyTemperature,
    HrvMetrics,
    FitnessMetrics,
    NutritionMetrics,
    MindfulnessMetrics,
    WorkoutSessions,
    HealthReports,
    // Advanced features tables
    AdvancedFeatureConfigs,
    HealthGoals,
    GoalProgressEntries,
    DataCollectionPrompts,
    PromptResponses,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase._internal() : super(_openCipheredDb());
  // For unit tests: pass a custom executor (e.g., NativeDatabase.memory())
  AppDatabase.forTesting(QueryExecutor e) : super(e);

  static AppDatabase? _instance;

  /// Singleton instance of the database
  static AppDatabase get instance {
    _instance ??= AppDatabase._internal();
    return _instance!;
  }

  // DAOs
  late final supplementDao = SupplementDao(this);
  late final experimentsDao = ExperimentsDao(this);
  late final experimentLogDao = ExperimentLogDao(this);
  late final userProfileDao = UserProfileDao(this);
  late final healthDao = HealthDao(this);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        // Migration from version 1 to 2: Add advanced_feature_configs table
        await m.createTable(advancedFeatureConfigs);
      }
    },
  );
}

LazyDatabase _openCipheredDb() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'biosage.db'));

    // With sqlcipher_flutter_libs in pubspec, the bundled SQLite is SQLCipher.
    // TODO: Apply PRAGMA key with a secret from flutter_secure_storage.
    final db = NativeDatabase.createInBackground(file);
    return db;
  });
}

@DriftAccessor(tables: [Supplements])
class SupplementDao extends DatabaseAccessor<AppDatabase>
    with _$SupplementDaoMixin {
  final AppDatabase _db;
  SupplementDao(this._db) : super(_db);

  Future<int> createSupplement(String name, {String? form, String? notes}) {
    return into(supplements).insert(
      SupplementsCompanion.insert(
        name: name,
        form: Value(form),
        notes: Value(notes),
      ),
    );
  }

  Stream<List<Supplement>> watchAll() => select(supplements).watch();
  Future<List<Supplement>> all() => select(supplements).get();
  Future<bool> updateSupplement(Supplement s) => update(supplements).replace(s);
  Future<int> deleteById(int id) =>
      (delete(supplements)..where((t) => t.id.equals(id))).go();
}

@DriftAccessor(tables: [ExperimentLogs])
class ExperimentLogDao extends DatabaseAccessor<AppDatabase>
    with _$ExperimentLogDaoMixin {
  final AppDatabase _db;
  ExperimentLogDao(this._db) : super(_db);

  /// Insert a new experiment log entry
  Future<int> insertLog({
    required DateTime ts,
    required String experimentId,
    String? note,
  }) {
    // Convert DateTime to YYYYMMDD format
    final ymd = ts.year * 10000 + ts.month * 100 + ts.day;
    // Parse experimentId as int
    final expId = int.parse(experimentId);

    return into(experimentLogs).insert(
      ExperimentLogsCompanion.insert(
        experimentId: expId,
        ymd: ymd,
        notes: Value(note),
        completed: const Value(true), // Assume logging means it was completed
      ),
    );
  }

  /// Watch all experiment logs
  Stream<List<ExperimentLog>> watchAll() => select(experimentLogs).watch();

  /// Get all experiment logs
  Future<List<ExperimentLog>> all() => select(experimentLogs).get();
}

@DriftAccessor(tables: [UserProfiles])
class UserProfileDao extends DatabaseAccessor<AppDatabase>
    with _$UserProfileDaoMixin {
  final AppDatabase _db;
  UserProfileDao(this._db) : super(_db);

  /// Get the user's profile (there should only be one)
  Future<UserProfile?> getUserProfile() async {
    final query = select(userProfiles)..limit(1);
    final results = await query.get();
    return results.isEmpty ? null : results.first;
  }

  /// Create or update user profile
  Future<int> upsertUserProfile({
    String? firstName,
    String? lastName,
    String? biologicalSex,
    DateTime? dateOfBirth,
    String? email,
    String? notes,
  }) async {
    final existing = await getUserProfile();

    if (existing == null) {
      // Create new profile
      return into(userProfiles).insert(
        UserProfilesCompanion.insert(
          firstName: Value(firstName),
          lastName: Value(lastName),
          biologicalSex: Value(biologicalSex),
          dateOfBirth: Value(dateOfBirth),
          email: Value(email),
          notes: Value(notes),
        ),
      );
    } else {
      // Update existing profile
      await (update(
        userProfiles,
      )..where((t) => t.id.equals(existing.id))).write(
        UserProfilesCompanion(
          firstName: Value(firstName),
          lastName: Value(lastName),
          biologicalSex: Value(biologicalSex),
          dateOfBirth: Value(dateOfBirth),
          email: Value(email),
          notes: Value(notes),
          updatedAt: Value(DateTime.now()),
        ),
      );
      return existing.id;
    }
  }

  /// Calculate user's age based on date of birth
  int? calculateAge(DateTime? dateOfBirth) {
    if (dateOfBirth == null) return null;

    final now = DateTime.now();
    int age = now.year - dateOfBirth.year;

    // Adjust if birthday hasn't occurred this year yet
    if (now.month < dateOfBirth.month ||
        (now.month == dateOfBirth.month && now.day < dateOfBirth.day)) {
      age--;
    }

    return age;
  }

  /// Get user's age
  Future<int?> getUserAge() async {
    final profile = await getUserProfile();
    return calculateAge(profile?.dateOfBirth);
  }
}

@DriftAccessor(
  tables: [
    HealthSyncs,
    DailySteps,
    ActiveEnergyDaily,
    DistanceDaily,
    HrSamples,
    SleepSessions,
    BodyMetrics,
    BloodPressure,
    BloodGlucose,
    RespiratoryMetrics,
    BodyTemperature,
    HrvMetrics,
    FitnessMetrics,
    NutritionMetrics,
    MindfulnessMetrics,
    WorkoutSessions,
  ],
)
class HealthDao extends DatabaseAccessor<AppDatabase> with _$HealthDaoMixin {
  final AppDatabase _db;
  HealthDao(this._db) : super(_db);

  // Sync log
  Future<int> insertSyncStart(DateTime startedAt) {
    return into(healthSyncs).insert(
      HealthSyncsCompanion.insert(startedAt: startedAt, ok: const Value(false)),
    );
  }

  Future<int> updateSyncEnd({
    required int id,
    required DateTime endedAt,
    required bool ok,
    String? message,
  }) async {
    return (update(healthSyncs)..where((t) => t.id.equals(id))).write(
      HealthSyncsCompanion(
        endedAt: Value(endedAt),
        ok: Value(ok),
        message: Value(message),
      ),
    );
  }

  // Upserts
  Future<void> upsertDailySteps(int ymd, int steps, {String? source}) async {
    await into(dailySteps).insertOnConflictUpdate(
      DailyStepsCompanion(
        ymd: Value(ymd),
        steps: Value(steps),
        source: Value(source),
      ),
    );
  }

  Future<void> upsertActiveEnergy(
    int ymd,
    double kcal, {
    String? source,
  }) async {
    await into(activeEnergyDaily).insertOnConflictUpdate(
      ActiveEnergyDailyCompanion(
        ymd: Value(ymd),
        kcal: Value(kcal),
        source: Value(source),
      ),
    );
  }

  Future<void> upsertDistance(int ymd, double meters, {String? source}) async {
    await into(distanceDaily).insertOnConflictUpdate(
      DistanceDailyCompanion(
        ymd: Value(ymd),
        meters: Value(meters),
        source: Value(source),
      ),
    );
  }

  Future<void> insertHrSamplesBulk(List<HrSamplesCompanion> rows) async {
    if (rows.isEmpty) return;
    await batch((b) => b.insertAll(hrSamples, rows));
  }

  Future<int> insertSleepSession({
    required DateTime start,
    required DateTime end,
    int? asleepSeconds,
    String? stage,
  }) {
    return into(sleepSessions).insert(
      SleepSessionsCompanion.insert(
        start: start,
        end: end,
        asleepSeconds: Value(asleepSeconds),
        stage: Value(stage),
      ),
    );
  }

  // Query methods for trends and status
  Future<HealthSync?> getLastSuccessfulSync() async {
    final query = select(healthSyncs)
      ..where((t) => t.ok.equals(true))
      ..orderBy([(t) => OrderingTerm.desc(t.endedAt)])
      ..limit(1);
    final results = await query.get();
    return results.isEmpty ? null : results.first;
  }

  Future<List<DailyStep>> getDailyStepsRange(int startYmd, int endYmd) async {
    final query = select(dailySteps)
      ..where((t) => t.ymd.isBetweenValues(startYmd, endYmd))
      ..orderBy([(t) => OrderingTerm.asc(t.ymd)]);
    return query.get();
  }

  Future<List<ActiveEnergyDailyData>> getActiveEnergyRange(
    int startYmd,
    int endYmd,
  ) async {
    final query = select(activeEnergyDaily)
      ..where((t) => t.ymd.isBetweenValues(startYmd, endYmd))
      ..orderBy([(t) => OrderingTerm.asc(t.ymd)]);
    return query.get();
  }

  Future<List<DistanceDailyData>> getDistanceRange(
    int startYmd,
    int endYmd,
  ) async {
    final query = select(distanceDaily)
      ..where((t) => t.ymd.isBetweenValues(startYmd, endYmd))
      ..orderBy([(t) => OrderingTerm.asc(t.ymd)]);
    return query.get();
  }

  // Heart rate data methods
  Future<List<HrSample>> getHrSamplesRange(DateTime start, DateTime end) async {
    final query = select(hrSamples)
      ..where((t) => t.ts.isBetweenValues(start, end))
      ..orderBy([(t) => OrderingTerm.asc(t.ts)]);
    return query.get();
  }

  Future<double?> getAverageHrInRange(DateTime start, DateTime end) async {
    final samples = await getHrSamplesRange(start, end);
    if (samples.isEmpty) return null;

    final total = samples.fold(0.0, (sum, sample) => sum + sample.bpm);
    return total / samples.length;
  }

  // Sleep data methods
  Future<List<SleepSession>> getSleepSessionsRange(
    DateTime start,
    DateTime end,
  ) async {
    final query = select(sleepSessions)
      ..where((t) => t.start.isBetweenValues(start, end))
      ..orderBy([(t) => OrderingTerm.asc(t.start)]);
    return query.get();
  }

  Future<int> getTotalSleepMinutesInRange(DateTime start, DateTime end) async {
    final sessions = await getSleepSessionsRange(start, end);
    return sessions.fold(
          0,
          (sum, session) => sum + (session.asleepSeconds ?? 0),
        ) ~/
        60;
  }

  // Body metrics methods
  Future<BodyMetric?> getLatestBodyMetrics() async {
    final query = select(bodyMetrics)
      ..orderBy([(t) => OrderingTerm.desc(t.ymd)])
      ..limit(1);
    final results = await query.get();
    return results.isEmpty ? null : results.first;
  }

  // Blood pressure methods
  Future<List<BloodPressureData>> getBloodPressureRange(
    DateTime start,
    DateTime end,
  ) async {
    final query = select(bloodPressure)
      ..where((t) => t.ts.isBetweenValues(start, end))
      ..orderBy([(t) => OrderingTerm.desc(t.ts)]);
    return query.get();
  }

  // Fitness metrics methods
  Future<FitnessMetric?> getLatestFitnessMetrics() async {
    final query = select(fitnessMetrics)
      ..orderBy([(t) => OrderingTerm.desc(t.ymd)])
      ..limit(1);
    final results = await query.get();
    return results.isEmpty ? null : results.first;
  }

  // Nutrition methods
  Future<List<NutritionMetric>> getNutritionRange(
    int startYmd,
    int endYmd,
  ) async {
    final query = select(nutritionMetrics)
      ..where((t) => t.ymd.isBetweenValues(startYmd, endYmd))
      ..orderBy([(t) => OrderingTerm.asc(t.ymd)]);
    return query.get();
  }

  // Workout methods
  Future<List<WorkoutSession>> getWorkoutsRange(
    DateTime start,
    DateTime end,
  ) async {
    final query = select(workoutSessions)
      ..where((t) => t.start.isBetweenValues(start, end))
      ..orderBy([(t) => OrderingTerm.desc(t.start)]);
    return query.get();
  }
}
