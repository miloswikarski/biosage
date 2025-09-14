import 'package:drift/drift.dart';

class Supplements extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get form => text().nullable()(); // capsule, powder, etc.
  TextColumn get notes => text().nullable()();
}

// --- Experiments tables ---

/// Experiments table for tracking health interventions
@DataClassName('Experiment')
class Experiments extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Title of the experiment (e.g., "Vitamin D3 Supplementation")
  TextColumn get title => text().withLength(min: 1, max: 200)();

  /// Detailed description of the experiment
  TextColumn get description => text()();

  /// Category: supplement, medication, lifestyle, diet, exercise, sleep
  TextColumn get category => text().withLength(min: 1, max: 50)();

  /// Start date of the experiment
  DateTimeColumn get startDate => dateTime()();

  /// End date of the experiment (null if ongoing)
  DateTimeColumn get endDate => dateTime().nullable()();

  /// Status: active, completed, paused, cancelled
  TextColumn get status => text().withDefault(const Constant('active'))();

  /// JSON parameters (dosage, frequency, specific details)
  TextColumn get parameters => text().nullable()();

  /// Health metrics to track (JSON array of metric names)
  TextColumn get trackedMetrics => text().nullable()();

  /// Notes and observations
  TextColumn get notes => text().nullable()();

  /// Created timestamp
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  /// Last updated timestamp
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

/// Experiment logs table for daily tracking
@DataClassName('ExperimentLog')
class ExperimentLogs extends Table {
  // No autoIncrement since we have a custom primaryKey

  /// Reference to the experiment
  IntColumn get experimentId =>
      integer().references(Experiments, #id, onDelete: KeyAction.cascade)();

  /// Date of the log entry (YYYYMMDD format)
  IntColumn get ymd => integer()();

  /// Whether the intervention was taken/performed on this day
  BoolColumn get completed => boolean().withDefault(const Constant(false))();

  /// Dosage or intensity (if applicable)
  TextColumn get dosage => text().nullable()();

  /// Time of day taken/performed
  TextColumn get timeOfDay => text().nullable()();

  /// Daily notes and observations
  TextColumn get notes => text().nullable()();

  /// Side effects or reactions
  TextColumn get sideEffects => text().nullable()();

  /// Subjective rating (1-10 scale)
  IntColumn get rating => integer().nullable()();

  /// Created timestamp
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {experimentId, ymd};
}

/// Experiment correlations table for tracking metric changes
@DataClassName('ExperimentCorrelation')
class ExperimentCorrelations extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Reference to the experiment
  IntColumn get experimentId =>
      integer().references(Experiments, #id, onDelete: KeyAction.cascade)();

  /// Health metric name (steps, heart_rate, sleep_duration, etc.)
  TextColumn get metricName => text()();

  /// Baseline value before experiment (average of pre-experiment period)
  RealColumn get baselineValue => real().nullable()();

  /// Current value during experiment (rolling average)
  RealColumn get currentValue => real().nullable()();

  /// Percentage change from baseline
  RealColumn get percentChange => real().nullable()();

  /// Statistical significance (p-value if calculated)
  RealColumn get pValue => real().nullable()();

  /// Number of data points used in calculation
  IntColumn get dataPoints => integer().withDefault(const Constant(0))();

  /// Last calculation timestamp
  DateTimeColumn get lastCalculated =>
      dateTime().withDefault(currentDateAndTime)();
}

// --- User Profile table ---

/// User profile information not available from HealthKit/Health Connect
@DataClassName('UserProfile')
class UserProfiles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get firstName => text().nullable()();
  TextColumn get lastName => text().nullable()();
  TextColumn get biologicalSex =>
      text().nullable()(); // 'male', 'female', 'other'
  DateTimeColumn get dateOfBirth => dateTime().nullable()();
  TextColumn get email => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// --- Health data tables ---

// Log of each health sync attempt
class HealthSyncs extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime().nullable()();
  BoolColumn get ok => boolean().withDefault(const Constant(false))();
  TextColumn get message => text().nullable()();
}

// YYYYMMDD as integer (e.g., 20250107) for daily rollups
class DailySteps extends Table {
  IntColumn get ymd => integer()();
  IntColumn get steps => integer().withDefault(const Constant(0))();
  TextColumn get source => text().nullable()();
  @override
  Set<Column> get primaryKey => {ymd};
}

class ActiveEnergyDaily extends Table {
  IntColumn get ymd => integer()();
  RealColumn get kcal => real().withDefault(const Constant(0.0))();
  TextColumn get source => text().nullable()();
  @override
  Set<Column> get primaryKey => {ymd};
}

class DistanceDaily extends Table {
  IntColumn get ymd => integer()();
  RealColumn get meters => real().withDefault(const Constant(0.0))();
  TextColumn get source => text().nullable()();
  @override
  Set<Column> get primaryKey => {ymd};
}

class HrSamples extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get ts => dateTime()();
  RealColumn get bpm => real()();
  TextColumn get source => text().nullable()();
}

class SleepSessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get start => dateTime()();
  DateTimeColumn get end => dateTime()();
  IntColumn get asleepSeconds => integer().nullable()();
  TextColumn get stage => text().nullable()();
}

// Body composition and vitals
class BodyMetrics extends Table {
  IntColumn get ymd => integer()(); // YYYYMMDD
  RealColumn get weight => real().nullable()(); // kg
  RealColumn get height => real().nullable()(); // meters
  RealColumn get bodyFatPercentage => real().nullable()(); // %
  RealColumn get bodyMassIndex => real().nullable()(); // BMI
  RealColumn get leanBodyMass => real().nullable()(); // kg
  RealColumn get bodyWaterMass => real().nullable()(); // kg
  RealColumn get waistCircumference => real().nullable()(); // meters
  TextColumn get source => text().nullable()();
  @override
  Set<Column> get primaryKey => {ymd};
}

// Blood pressure and cardiovascular
class BloodPressure extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get ts => dateTime()();
  RealColumn get systolic => real()(); // mmHg
  RealColumn get diastolic => real()(); // mmHg
  TextColumn get source => text().nullable()();
}

// Blood glucose and metabolic
class BloodGlucose extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get ts => dateTime()();
  RealColumn get glucose => real()(); // mg/dL
  TextColumn get source => text().nullable()();
}

// Respiratory and oxygen
class RespiratoryMetrics extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get ts => dateTime()();
  RealColumn get bloodOxygen => real().nullable()(); // %
  RealColumn get respiratoryRate => real().nullable()(); // breaths/min
  TextColumn get source => text().nullable()();
}

// Body temperature
class BodyTemperature extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get ts => dateTime()();
  RealColumn get temperature => real()(); // Celsius
  TextColumn get source => text().nullable()();
}

// Heart rate variability
class HrvMetrics extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get ts => dateTime()();
  RealColumn get rmssd => real().nullable()(); // ms
  RealColumn get sdnn => real().nullable()(); // ms
  TextColumn get source => text().nullable()();
}

// Fitness and activity metrics
class FitnessMetrics extends Table {
  IntColumn get ymd => integer()(); // YYYYMMDD
  RealColumn get vo2Max => real().nullable()(); // mL/kg/min
  IntColumn get restingHeartRate => integer().nullable()(); // bpm
  IntColumn get walkingHeartRate => integer().nullable()(); // bpm
  RealColumn get walkingSpeed => real().nullable()(); // m/s
  IntColumn get flightsClimbed => integer().nullable()(); // count
  IntColumn get exerciseMinutes => integer().nullable()(); // minutes
  TextColumn get source => text().nullable()();
  @override
  Set<Column> get primaryKey => {ymd};
}

// Nutrition and hydration
class NutritionMetrics extends Table {
  IntColumn get ymd => integer()(); // YYYYMMDD
  RealColumn get waterIntake => real().nullable()(); // liters
  RealColumn get caffeine => real().nullable()(); // mg
  RealColumn get protein => real().nullable()(); // g
  RealColumn get carbs => real().nullable()(); // g
  RealColumn get fat => real().nullable()(); // g
  RealColumn get fiber => real().nullable()(); // g
  RealColumn get sugar => real().nullable()(); // g
  RealColumn get sodium => real().nullable()(); // mg
  IntColumn get calories => integer().nullable()(); // kcal
  TextColumn get source => text().nullable()();
  @override
  Set<Column> get primaryKey => {ymd};
}

// Mindfulness and mental health
class MindfulnessMetrics extends Table {
  IntColumn get ymd => integer()(); // YYYYMMDD
  IntColumn get mindfulnessMinutes => integer().nullable()(); // minutes
  IntColumn get headacheMinutes => integer().nullable()(); // minutes
  TextColumn get headacheSeverity =>
      text().nullable()(); // NONE, MILD, MODERATE, SEVERE
  TextColumn get source => text().nullable()();
  @override
  Set<Column> get primaryKey => {ymd};
}

// Workout sessions
class WorkoutSessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get start => dateTime()();
  DateTimeColumn get end => dateTime()();
  TextColumn get workoutType => text()(); // RUNNING, CYCLING, etc.
  IntColumn get durationMinutes => integer()();
  RealColumn get distance => real().nullable()(); // meters
  RealColumn get activeEnergyBurned => real().nullable()(); // kcal
  IntColumn get averageHeartRate => integer().nullable()(); // bpm
  IntColumn get maxHeartRate => integer().nullable()(); // bpm
  TextColumn get source => text().nullable()();
}

// Health Reports table for storing generated reports
class HealthReports extends Table {
  TextColumn get id => text()(); // UUID or timestamp-based ID
  TextColumn get type => text()(); // weekly, monthly, quarterly, custom
  TextColumn get category => text()(); // overall, fitness, sleep, etc.
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime()();
  DateTimeColumn get generatedAt => dateTime()();
  TextColumn get title => text()();
  TextColumn get summary => text()();
  TextColumn get insights => text()();
  TextColumn get recommendations => text()();
  TextColumn get keyMetrics => text()(); // JSON array as string
  TextColumn get trends => text()(); // JSON array as string
  TextColumn get data => text()(); // JSON object as string

  @override
  Set<Column> get primaryKey => {id};
}

// --- Advanced Health Features Configuration ---

/// Advanced features configuration table
@DataClassName('AdvancedFeatureConfig')
class AdvancedFeatureConfigs extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Feature identifier (e.g., 'healthkit_write', 'proactive_collection', 'ai_speech')
  TextColumn get featureId => text().unique()();

  /// Whether the feature is enabled
  BoolColumn get enabled => boolean().withDefault(const Constant(false))();

  /// Feature-specific configuration as JSON
  TextColumn get config => text().nullable()();

  /// When the feature was first enabled
  DateTimeColumn get enabledAt => dateTime().nullable()();

  /// Last time the feature was used
  DateTimeColumn get lastUsedAt => dateTime().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

// --- Health Goals System ---

/// Health goals table for tracking user objectives
@DataClassName('HealthGoal')
class HealthGoals extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Goal title (e.g., "Walk 10,000 steps daily")
  TextColumn get title => text().withLength(min: 1, max: 200)();

  /// Goal description
  TextColumn get description => text().nullable()();

  /// Goal category (steps, weight, heart_rate, sleep, etc.)
  TextColumn get category => text().withLength(min: 1, max: 50)();

  /// Goal type: daily, weekly, monthly, one_time, custom
  TextColumn get goalType => text().withDefault(const Constant('daily'))();

  /// Target value (numeric goals)
  RealColumn get targetValue => real().nullable()();

  /// Target unit (steps, kg, hours, etc.)
  TextColumn get targetUnit => text().nullable()();

  /// Current progress value
  RealColumn get currentValue => real().withDefault(const Constant(0))();

  /// Goal start date
  DateTimeColumn get startDate => dateTime()();

  /// Goal end date (null for ongoing goals)
  DateTimeColumn get endDate => dateTime().nullable()();

  /// Goal status: active, completed, paused, cancelled
  TextColumn get status => text().withDefault(const Constant('active'))();

  /// Priority level: low, medium, high
  TextColumn get priority => text().withDefault(const Constant('medium'))();

  /// Reminder settings as JSON
  TextColumn get reminderConfig => text().nullable()();

  /// Achievement data as JSON (badges, streaks, etc.)
  TextColumn get achievements => text().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

/// Goal progress tracking table
@DataClassName('GoalProgress')
class GoalProgressEntries extends Table {
  /// Reference to the goal
  IntColumn get goalId =>
      integer().references(HealthGoals, #id, onDelete: KeyAction.cascade)();

  /// Date of progress entry (YYYYMMDD format)
  IntColumn get ymd => integer()();

  /// Progress value for this date
  RealColumn get value => real()();

  /// Whether the goal was achieved on this date
  BoolColumn get achieved => boolean().withDefault(const Constant(false))();

  /// Notes for this progress entry
  TextColumn get notes => text().nullable()();

  /// Data source (manual, healthkit, calculated, etc.)
  TextColumn get source => text().withDefault(const Constant('manual'))();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {goalId, ymd};
}

// --- Proactive Data Collection System ---

/// Data collection prompts configuration
@DataClassName('DataCollectionPrompt')
class DataCollectionPrompts extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Health data category (weight, blood_pressure, mood, etc.)
  TextColumn get category => text().withLength(min: 1, max: 50)();

  /// Whether prompts are enabled for this category
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();

  /// Prompt frequency: daily, weekly, bi_weekly, monthly, smart
  TextColumn get frequency => text().withDefault(const Constant('smart'))();

  /// Preferred time of day for prompts (JSON array of hours)
  TextColumn get preferredTimes => text().nullable()();

  /// Last time user was prompted for this category
  DateTimeColumn get lastPromptedAt => dateTime().nullable()();

  /// Last time user entered data for this category
  DateTimeColumn get lastDataEntryAt => dateTime().nullable()();

  /// Number of times user dismissed prompts
  IntColumn get dismissCount => integer().withDefault(const Constant(0))();

  /// AI-generated prompt templates as JSON
  TextColumn get promptTemplates => text().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

/// User responses to data collection prompts
@DataClassName('PromptResponse')
class PromptResponses extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Reference to the prompt configuration
  IntColumn get promptId => integer().references(
    DataCollectionPrompts,
    #id,
    onDelete: KeyAction.cascade,
  )();

  /// When the prompt was shown
  DateTimeColumn get promptedAt => dateTime()();

  /// User response: completed, dismissed, snoozed
  TextColumn get response => text()();

  /// If completed, the entered value
  RealColumn get enteredValue => real().nullable()();

  /// Entry method: manual, voice, ai_assisted
  TextColumn get entryMethod => text().nullable()();

  /// Time taken to respond (seconds)
  IntColumn get responseTimeSeconds => integer().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
