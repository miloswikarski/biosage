// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'BioSage';

  @override
  String get homeTitle => 'Today';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get permissionsTitle => 'Health Permissions';

  @override
  String get navHome => 'Home';

  @override
  String get navSettings => 'Settings';

  @override
  String get navPermissions => 'Permissions';

  @override
  String get apiKeyLabel => 'OpenAI API Key';

  @override
  String get modelLabel => 'Model';

  @override
  String get save => 'Save';

  @override
  String get permissionsRequest => 'Request permissions';

  @override
  String get permissionsGranted => 'Permissions granted';

  @override
  String get permissionsPartial => 'Some permissions not granted';

  @override
  String get language => 'Language';

  @override
  String get systemDefault => 'System default';

  @override
  String get english => 'English';

  @override
  String get czech => 'Czech';

  @override
  String get homeLoadMetrics => 'Load sample metrics';

  @override
  String get homeStepsToday => 'Steps today';

  @override
  String get homeAvgHeartRate => 'Avg heart rate';

  @override
  String get homeSync7d => 'Sync last 7 days';

  @override
  String get homeSyncDone => 'Health data synced';

  @override
  String get healthStatusTitle => 'Health Sync Status';

  @override
  String get healthStatusLoading => 'Loading sync status...';

  @override
  String get healthStatusLastSync => 'Last sync';

  @override
  String get healthStatusRecent => 'Recent';

  @override
  String get healthStatusOld => 'Needs update';

  @override
  String get healthStatusNever => 'Never synced';

  @override
  String get healthTrendsTitle => 'Health Trends';

  @override
  String get healthTrends7d => '7d';

  @override
  String get healthTrends14d => '14d';

  @override
  String get healthTrends30d => '30d';

  @override
  String get documentsTitle => 'Documents';

  @override
  String get documentsUpload => 'Upload Document';

  @override
  String get documentsEmpty => 'No documents yet';

  @override
  String get documentsEmptySubtitle =>
      'Upload PDF or text files to get started';

  @override
  String get assistantTitle => 'AI Assistant';

  @override
  String get assistantEmpty => 'AI Health Assistant';

  @override
  String get assistantEmptySubtitle =>
      'Ask me about your health data, research questions, or biohacking strategies';

  @override
  String get assistantThinking => 'Thinking...';

  @override
  String get assistantInputHint => 'Ask about your health data...';

  @override
  String get healthTrendsAvgSteps => 'Avg Steps';

  @override
  String get healthTrendsAvgEnergy => 'Avg Energy';

  @override
  String get healthTrendsAvgDistance => 'Avg Distance';

  @override
  String get healthTrendsNoData => 'No data available';

  @override
  String get experimentsTitle => 'Experiments';

  @override
  String get experimentsActive => 'Active';

  @override
  String get experimentsCompleted => 'Completed';

  @override
  String get experimentsPaused => 'Paused';

  @override
  String get experimentsCancelled => 'Cancelled';

  @override
  String get experimentsEmpty => 'No experiments yet';

  @override
  String get experimentsEmptyActive =>
      'No active experiments\nStart tracking a health intervention';

  @override
  String get experimentsEmptyCompleted => 'No completed experiments yet';

  @override
  String get experimentsEmptyPaused => 'No paused experiments';

  @override
  String get experimentsEmptyCancelled => 'No cancelled experiments';

  @override
  String get experimentsCreateFirst => 'Create First Experiment';

  @override
  String get experimentsDays => 'days';

  @override
  String get reportsTitle => 'Health Reports';

  @override
  String get reportsGenerate => 'Generate Report';

  @override
  String get documentDetails => 'Document Details';

  @override
  String get documentNotes => 'Notes';

  @override
  String get generateAINotes => 'Generate AI Notes';

  @override
  String get saveNotes => 'Save Notes';

  @override
  String get notesSaved => 'Notes saved successfully';

  @override
  String get addNotesHint =>
      'Add contextual notes, dates, or other important information about this document...';

  @override
  String get aiNotesGenerated => 'AI notes generated successfully';

  @override
  String get aiNotesGenerationFailed =>
      'Failed to generate AI notes. Please check your OpenAI API key.';

  @override
  String get fileType => 'Type:';

  @override
  String get fileSize => 'Size:';

  @override
  String get uploadedAt => 'Uploaded:';

  @override
  String get processedAt => 'Processed:';

  @override
  String get chunksStored => 'Chunks:';

  @override
  String get quickActions => 'Quick Actions';

  @override
  String get todaysMetrics => 'Today\'s Metrics';

  @override
  String get experiments => 'Experiments';

  @override
  String get aiAssistant => 'AI Assistant';

  @override
  String get documents => 'Documents';

  @override
  String get healthReports => 'Health Reports';

  @override
  String get clearConversation => 'Clear Conversation';

  @override
  String get clearConversationConfirm =>
      'Are you sure you want to clear the conversation history?';

  @override
  String get cancel => 'Cancel';

  @override
  String get clear => 'Clear';

  @override
  String get clearConversationTooltip => 'Clear conversation';

  @override
  String get error => 'Error';

  @override
  String get failedToInitializeAI => 'Failed to initialize AI Assistant';

  @override
  String get pleaseConfigureAPIKey =>
      'Please configure your OpenAI API key in Settings';

  @override
  String get goToSettings => 'Go to Settings';

  @override
  String get initializingAI => 'Initializing AI Assistant...';

  @override
  String get howAreMyStepsTrending => 'How are my steps trending?';

  @override
  String get analyzeMySleepPatterns => 'Analyze my sleep patterns';

  @override
  String get heartRateInsights => 'Heart rate insights';

  @override
  String get supplementRecommendations => 'Supplement recommendations';

  @override
  String get docPrefix => 'Doc:';

  @override
  String get emptyResponse => 'Empty response';

  @override
  String get markdownRenderingFailed => 'Note: Markdown rendering failed';

  @override
  String get profileSetup => 'Profile Setup';

  @override
  String get profileSetupSubtitle =>
      'Set your basic information for better AI insights';

  @override
  String get backupExport => 'Backup & Export';

  @override
  String get backupExportSubtitle =>
      'Create backups and export your health data';

  @override
  String get gptMini => 'GPT-4o mini';

  @override
  String get gpt4o => 'GPT-4o';

  @override
  String get temperature => 'Temperature (0.0 - 2.0)';

  @override
  String get temperatureHint => '0.7';

  @override
  String get maxTokens => 'Max Tokens (1 - 4000)';

  @override
  String get maxTokensHint => '2000';

  @override
  String get backgroundHealthSync => 'Background Health Sync';

  @override
  String get backgroundHealthSyncSubtitle =>
      'Automatically sync health data every 6 hours';

  @override
  String get saved => 'Saved';

  @override
  String get createExperiment => 'Create Experiment';

  @override
  String get title => 'Title';

  @override
  String get titleHint => 'e.g., Vitamin D3 Supplementation';

  @override
  String get pleaseEnterTitle => 'Please enter a title';

  @override
  String get description => 'Description';

  @override
  String get descriptionHint =>
      'Describe your experiment goals and methodology';

  @override
  String get pleaseEnterDescription => 'Please enter a description';

  @override
  String get category => 'Category';

  @override
  String get startDate => 'Start Date';

  @override
  String get dosage => 'Dosage (optional)';

  @override
  String get dosageHint => 'e.g., 2000 IU, 500mg, 1 tablet';

  @override
  String get frequency => 'Frequency (optional)';

  @override
  String get frequencyHint => 'e.g., Daily, Twice daily, Every other day';

  @override
  String get metricsToTrack => 'Metrics to Track';

  @override
  String get notes => 'Notes (optional)';

  @override
  String get notesHint => 'Additional notes about this experiment';

  @override
  String get experimentCreatedSuccessfully =>
      'Experiment created successfully!';

  @override
  String get errorCreatingExperiment => 'Error creating experiment';

  @override
  String get errorLoadingExperiments => 'Error loading experiments';

  @override
  String get started => 'Started';

  @override
  String get supplement => 'Supplement';

  @override
  String get medication => 'Medication';

  @override
  String get lifestyle => 'Lifestyle';

  @override
  String get diet => 'Diet';

  @override
  String get exercise => 'Exercise';

  @override
  String get sleep => 'Sleep';

  @override
  String get steps => 'Steps';

  @override
  String get activeEnergy => 'Active Energy';

  @override
  String get distance => 'Distance';

  @override
  String get heartRate => 'Heart Rate';

  @override
  String get sleepDuration => 'Sleep Duration';

  @override
  String get backupAndExport => 'Backup & Export';

  @override
  String get initializationError => 'Initialization Error';

  @override
  String get retry => 'Retry';

  @override
  String get initializingBackupService => 'Initializing backup service...';

  @override
  String get creatingFullBackup => 'Creating full backup...';

  @override
  String get backupCreatedSuccessfully =>
      'Backup created and shared successfully!';

  @override
  String get errorCreatingBackup => 'Error creating backup';

  @override
  String get selectingBackupFile => 'Selecting backup file...';

  @override
  String get backupRestoredSuccessfully => 'Backup restored successfully!';

  @override
  String get errorRestoringBackup => 'Error restoring backup';

  @override
  String get backup => 'Backup';

  @override
  String get backupDescription =>
      'Create a complete backup of all your BioSage data including health metrics, experiments, documents, and settings.';

  @override
  String get createFullBackup => 'Create Full Backup';

  @override
  String get restoreBackup => 'Restore Backup';

  @override
  String get exportData => 'Export Data';

  @override
  String get exportDataDescription =>
      'Export specific data types in JSON or CSV format for analysis or sharing with healthcare providers.';

  @override
  String get healthData => 'Health Data';

  @override
  String get healthDataDescription =>
      'Steps, heart rate, sleep, and other health metrics';

  @override
  String get experimentsData => 'Experiments';

  @override
  String get experimentsDataDescription =>
      'Health interventions, logs, and correlations';

  @override
  String get documentsData => 'Documents';

  @override
  String get documentsDataDescription => 'Document metadata and information';

  @override
  String get userProfile => 'User Profile';

  @override
  String get userProfileDescription => 'Personal information and settings';

  @override
  String get privacyNotice => 'Privacy Notice';

  @override
  String get privacyNoticeText =>
      '• All data remains on your device during export\n• Backups are created locally and shared through your chosen method\n• No data is sent to external servers during backup/export\n• You control where your exported data is stored and shared';

  @override
  String get json => 'JSON';

  @override
  String get csv => 'CSV';

  @override
  String get reportGeneratedSuccessfully => 'Report generated successfully';

  @override
  String get errorGeneratingReport => 'Error generating report';

  @override
  String get initializingReportsService => 'Initializing reports service...';

  @override
  String get weeklyOverallReport => 'Weekly Overall Report';

  @override
  String get monthlyFitnessReport => 'Monthly Fitness Report';

  @override
  String get monthlySleepReport => 'Monthly Sleep Report';

  @override
  String get monthlyCardiovascularReport => 'Monthly Cardiovascular Report';

  @override
  String get quarterlyOverallReport => 'Quarterly Overall Report';

  @override
  String get experimentsReport => 'Experiments Report';

  @override
  String get noReportsYet => 'No reports generated yet';

  @override
  String get tapToGenerateFirstReport =>
      'Tap the + button to generate your first health report';

  @override
  String get generateWeeklyReport => 'Generate Weekly Report';

  @override
  String get keyMetrics => 'key metrics';

  @override
  String get generated => 'Generated';

  @override
  String get today => 'today';

  @override
  String get yesterday => 'yesterday';

  @override
  String get daysAgo => 'days ago';
}
