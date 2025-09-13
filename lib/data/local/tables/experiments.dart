import 'package:drift/drift.dart';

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
  IntColumn get id => integer().autoIncrement()();
  
  /// Reference to the experiment
  IntColumn get experimentId => integer().references(Experiments, #id, onDelete: KeyAction.cascade)();
  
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
  IntColumn get experimentId => integer().references(Experiments, #id, onDelete: KeyAction.cascade)();
  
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
  DateTimeColumn get lastCalculated => dateTime().withDefault(currentDateAndTime)();
}
