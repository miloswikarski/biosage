import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_cs.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('cs'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'BioSage'**
  String get appTitle;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get homeTitle;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @permissionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Health Permissions'**
  String get permissionsTitle;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @navPermissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get navPermissions;

  /// No description provided for @apiKeyLabel.
  ///
  /// In en, this message translates to:
  /// **'OpenAI API Key'**
  String get apiKeyLabel;

  /// No description provided for @modelLabel.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get modelLabel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @permissionsRequest.
  ///
  /// In en, this message translates to:
  /// **'Request permissions'**
  String get permissionsRequest;

  /// No description provided for @permissionsGranted.
  ///
  /// In en, this message translates to:
  /// **'Permissions granted'**
  String get permissionsGranted;

  /// No description provided for @permissionsPartial.
  ///
  /// In en, this message translates to:
  /// **'Some permissions not granted'**
  String get permissionsPartial;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get systemDefault;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @czech.
  ///
  /// In en, this message translates to:
  /// **'Czech'**
  String get czech;

  /// No description provided for @homeLoadMetrics.
  ///
  /// In en, this message translates to:
  /// **'Load sample metrics'**
  String get homeLoadMetrics;

  /// No description provided for @homeStepsToday.
  ///
  /// In en, this message translates to:
  /// **'Steps today'**
  String get homeStepsToday;

  /// No description provided for @homeAvgHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Avg heart rate'**
  String get homeAvgHeartRate;

  /// No description provided for @homeSync7d.
  ///
  /// In en, this message translates to:
  /// **'Sync last 7 days'**
  String get homeSync7d;

  /// No description provided for @homeSyncDone.
  ///
  /// In en, this message translates to:
  /// **'Health data synced'**
  String get homeSyncDone;

  /// No description provided for @healthStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Health Sync Status'**
  String get healthStatusTitle;

  /// No description provided for @healthStatusLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading sync status...'**
  String get healthStatusLoading;

  /// No description provided for @healthStatusLastSync.
  ///
  /// In en, this message translates to:
  /// **'Last sync'**
  String get healthStatusLastSync;

  /// No description provided for @healthStatusRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get healthStatusRecent;

  /// No description provided for @healthStatusOld.
  ///
  /// In en, this message translates to:
  /// **'Needs update'**
  String get healthStatusOld;

  /// No description provided for @healthStatusNever.
  ///
  /// In en, this message translates to:
  /// **'Never synced'**
  String get healthStatusNever;

  /// No description provided for @healthTrendsTitle.
  ///
  /// In en, this message translates to:
  /// **'Health Trends'**
  String get healthTrendsTitle;

  /// No description provided for @healthTrends7d.
  ///
  /// In en, this message translates to:
  /// **'7d'**
  String get healthTrends7d;

  /// No description provided for @healthTrends14d.
  ///
  /// In en, this message translates to:
  /// **'14d'**
  String get healthTrends14d;

  /// No description provided for @healthTrends30d.
  ///
  /// In en, this message translates to:
  /// **'30d'**
  String get healthTrends30d;

  /// No description provided for @documentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get documentsTitle;

  /// No description provided for @documentsUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload Document'**
  String get documentsUpload;

  /// No description provided for @documentsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No documents yet'**
  String get documentsEmpty;

  /// No description provided for @documentsEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Upload PDF or text files to get started'**
  String get documentsEmptySubtitle;

  /// No description provided for @assistantTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Assistant'**
  String get assistantTitle;

  /// No description provided for @assistantEmpty.
  ///
  /// In en, this message translates to:
  /// **'AI Health Assistant'**
  String get assistantEmpty;

  /// No description provided for @assistantEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ask me about your health data, research questions, or biohacking strategies'**
  String get assistantEmptySubtitle;

  /// No description provided for @assistantThinking.
  ///
  /// In en, this message translates to:
  /// **'Thinking...'**
  String get assistantThinking;

  /// No description provided for @assistantInputHint.
  ///
  /// In en, this message translates to:
  /// **'Ask about your health data...'**
  String get assistantInputHint;

  /// No description provided for @healthTrendsAvgSteps.
  ///
  /// In en, this message translates to:
  /// **'Avg Steps'**
  String get healthTrendsAvgSteps;

  /// No description provided for @healthTrendsAvgEnergy.
  ///
  /// In en, this message translates to:
  /// **'Avg Energy'**
  String get healthTrendsAvgEnergy;

  /// No description provided for @healthTrendsAvgDistance.
  ///
  /// In en, this message translates to:
  /// **'Avg Distance'**
  String get healthTrendsAvgDistance;

  /// No description provided for @healthTrendsNoData.
  ///
  /// In en, this message translates to:
  /// **'No data available'**
  String get healthTrendsNoData;

  /// No description provided for @experimentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Experiments'**
  String get experimentsTitle;

  /// No description provided for @experimentsActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get experimentsActive;

  /// No description provided for @experimentsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get experimentsCompleted;

  /// No description provided for @experimentsPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get experimentsPaused;

  /// No description provided for @experimentsCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get experimentsCancelled;

  /// No description provided for @experimentsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No experiments yet'**
  String get experimentsEmpty;

  /// No description provided for @experimentsEmptyActive.
  ///
  /// In en, this message translates to:
  /// **'No active experiments\nStart tracking a health intervention'**
  String get experimentsEmptyActive;

  /// No description provided for @experimentsEmptyCompleted.
  ///
  /// In en, this message translates to:
  /// **'No completed experiments yet'**
  String get experimentsEmptyCompleted;

  /// No description provided for @experimentsEmptyPaused.
  ///
  /// In en, this message translates to:
  /// **'No paused experiments'**
  String get experimentsEmptyPaused;

  /// No description provided for @experimentsEmptyCancelled.
  ///
  /// In en, this message translates to:
  /// **'No cancelled experiments'**
  String get experimentsEmptyCancelled;

  /// No description provided for @experimentsCreateFirst.
  ///
  /// In en, this message translates to:
  /// **'Create First Experiment'**
  String get experimentsCreateFirst;

  /// No description provided for @experimentsDays.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get experimentsDays;

  /// No description provided for @reportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Health Reports'**
  String get reportsTitle;

  /// No description provided for @reportsGenerate.
  ///
  /// In en, this message translates to:
  /// **'Generate Report'**
  String get reportsGenerate;

  /// No description provided for @documentDetails.
  ///
  /// In en, this message translates to:
  /// **'Document Details'**
  String get documentDetails;

  /// No description provided for @documentNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get documentNotes;

  /// No description provided for @generateAINotes.
  ///
  /// In en, this message translates to:
  /// **'Generate AI Notes'**
  String get generateAINotes;

  /// No description provided for @saveNotes.
  ///
  /// In en, this message translates to:
  /// **'Save Notes'**
  String get saveNotes;

  /// No description provided for @notesSaved.
  ///
  /// In en, this message translates to:
  /// **'Notes saved successfully'**
  String get notesSaved;

  /// No description provided for @addNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Add contextual notes, dates, or other important information about this document...'**
  String get addNotesHint;

  /// No description provided for @aiNotesGenerated.
  ///
  /// In en, this message translates to:
  /// **'AI notes generated successfully'**
  String get aiNotesGenerated;

  /// No description provided for @aiNotesGenerationFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to generate AI notes. Please check your OpenAI API key.'**
  String get aiNotesGenerationFailed;

  /// No description provided for @fileType.
  ///
  /// In en, this message translates to:
  /// **'Type:'**
  String get fileType;

  /// No description provided for @fileSize.
  ///
  /// In en, this message translates to:
  /// **'Size:'**
  String get fileSize;

  /// No description provided for @uploadedAt.
  ///
  /// In en, this message translates to:
  /// **'Uploaded:'**
  String get uploadedAt;

  /// No description provided for @processedAt.
  ///
  /// In en, this message translates to:
  /// **'Processed:'**
  String get processedAt;

  /// No description provided for @chunksStored.
  ///
  /// In en, this message translates to:
  /// **'Chunks:'**
  String get chunksStored;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// No description provided for @todaysMetrics.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Metrics'**
  String get todaysMetrics;

  /// No description provided for @experiments.
  ///
  /// In en, this message translates to:
  /// **'Experiments'**
  String get experiments;

  /// No description provided for @aiAssistant.
  ///
  /// In en, this message translates to:
  /// **'AI Assistant'**
  String get aiAssistant;

  /// No description provided for @documents.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get documents;

  /// No description provided for @healthReports.
  ///
  /// In en, this message translates to:
  /// **'Health Reports'**
  String get healthReports;

  /// No description provided for @clearConversation.
  ///
  /// In en, this message translates to:
  /// **'Clear Conversation'**
  String get clearConversation;

  /// No description provided for @clearConversationConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to clear the conversation history?'**
  String get clearConversationConfirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @clearConversationTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear conversation'**
  String get clearConversationTooltip;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @failedToInitializeAI.
  ///
  /// In en, this message translates to:
  /// **'Failed to initialize AI Assistant'**
  String get failedToInitializeAI;

  /// No description provided for @pleaseConfigureAPIKey.
  ///
  /// In en, this message translates to:
  /// **'Please configure your OpenAI API key in Settings'**
  String get pleaseConfigureAPIKey;

  /// No description provided for @goToSettings.
  ///
  /// In en, this message translates to:
  /// **'Go to Settings'**
  String get goToSettings;

  /// No description provided for @initializingAI.
  ///
  /// In en, this message translates to:
  /// **'Initializing AI Assistant...'**
  String get initializingAI;

  /// No description provided for @howAreMyStepsTrending.
  ///
  /// In en, this message translates to:
  /// **'How are my steps trending?'**
  String get howAreMyStepsTrending;

  /// No description provided for @analyzeMySleepPatterns.
  ///
  /// In en, this message translates to:
  /// **'Analyze my sleep patterns'**
  String get analyzeMySleepPatterns;

  /// No description provided for @heartRateInsights.
  ///
  /// In en, this message translates to:
  /// **'Heart rate insights'**
  String get heartRateInsights;

  /// No description provided for @supplementRecommendations.
  ///
  /// In en, this message translates to:
  /// **'Supplement recommendations'**
  String get supplementRecommendations;

  /// No description provided for @docPrefix.
  ///
  /// In en, this message translates to:
  /// **'Doc:'**
  String get docPrefix;

  /// No description provided for @emptyResponse.
  ///
  /// In en, this message translates to:
  /// **'Empty response'**
  String get emptyResponse;

  /// No description provided for @markdownRenderingFailed.
  ///
  /// In en, this message translates to:
  /// **'Note: Markdown rendering failed'**
  String get markdownRenderingFailed;

  /// No description provided for @profileSetup.
  ///
  /// In en, this message translates to:
  /// **'Profile Setup'**
  String get profileSetup;

  /// No description provided for @profileSetupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set your basic information for better AI insights'**
  String get profileSetupSubtitle;

  /// No description provided for @backupExport.
  ///
  /// In en, this message translates to:
  /// **'Backup & Export'**
  String get backupExport;

  /// No description provided for @backupExportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create backups and export your health data'**
  String get backupExportSubtitle;

  /// No description provided for @gptMini.
  ///
  /// In en, this message translates to:
  /// **'GPT-4o mini'**
  String get gptMini;

  /// No description provided for @gpt4o.
  ///
  /// In en, this message translates to:
  /// **'GPT-4o'**
  String get gpt4o;

  /// No description provided for @temperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature (0.0 - 2.0)'**
  String get temperature;

  /// No description provided for @temperatureHint.
  ///
  /// In en, this message translates to:
  /// **'0.7'**
  String get temperatureHint;

  /// No description provided for @maxTokens.
  ///
  /// In en, this message translates to:
  /// **'Max Tokens (1 - 4000)'**
  String get maxTokens;

  /// No description provided for @maxTokensHint.
  ///
  /// In en, this message translates to:
  /// **'2000'**
  String get maxTokensHint;

  /// No description provided for @backgroundHealthSync.
  ///
  /// In en, this message translates to:
  /// **'Background Health Sync'**
  String get backgroundHealthSync;

  /// No description provided for @backgroundHealthSyncSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Automatically sync health data every 6 hours'**
  String get backgroundHealthSyncSubtitle;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @createExperiment.
  ///
  /// In en, this message translates to:
  /// **'Create Experiment'**
  String get createExperiment;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @titleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Vitamin D3 Supplementation'**
  String get titleHint;

  /// No description provided for @pleaseEnterTitle.
  ///
  /// In en, this message translates to:
  /// **'Please enter a title'**
  String get pleaseEnterTitle;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @descriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Describe your experiment goals and methodology'**
  String get descriptionHint;

  /// No description provided for @pleaseEnterDescription.
  ///
  /// In en, this message translates to:
  /// **'Please enter a description'**
  String get pleaseEnterDescription;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get startDate;

  /// No description provided for @dosage.
  ///
  /// In en, this message translates to:
  /// **'Dosage (optional)'**
  String get dosage;

  /// No description provided for @dosageHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., 2000 IU, 500mg, 1 tablet'**
  String get dosageHint;

  /// No description provided for @frequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency (optional)'**
  String get frequency;

  /// No description provided for @frequencyHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Daily, Twice daily, Every other day'**
  String get frequencyHint;

  /// No description provided for @metricsToTrack.
  ///
  /// In en, this message translates to:
  /// **'Metrics to Track'**
  String get metricsToTrack;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get notes;

  /// No description provided for @notesHint.
  ///
  /// In en, this message translates to:
  /// **'Additional notes about this experiment'**
  String get notesHint;

  /// No description provided for @experimentCreatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Experiment created successfully!'**
  String get experimentCreatedSuccessfully;

  /// No description provided for @errorCreatingExperiment.
  ///
  /// In en, this message translates to:
  /// **'Error creating experiment'**
  String get errorCreatingExperiment;

  /// No description provided for @errorLoadingExperiments.
  ///
  /// In en, this message translates to:
  /// **'Error loading experiments'**
  String get errorLoadingExperiments;

  /// No description provided for @started.
  ///
  /// In en, this message translates to:
  /// **'Started'**
  String get started;

  /// No description provided for @supplement.
  ///
  /// In en, this message translates to:
  /// **'Supplement'**
  String get supplement;

  /// No description provided for @medication.
  ///
  /// In en, this message translates to:
  /// **'Medication'**
  String get medication;

  /// No description provided for @lifestyle.
  ///
  /// In en, this message translates to:
  /// **'Lifestyle'**
  String get lifestyle;

  /// No description provided for @diet.
  ///
  /// In en, this message translates to:
  /// **'Diet'**
  String get diet;

  /// No description provided for @exercise.
  ///
  /// In en, this message translates to:
  /// **'Exercise'**
  String get exercise;

  /// No description provided for @sleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get sleep;

  /// No description provided for @steps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get steps;

  /// No description provided for @activeEnergy.
  ///
  /// In en, this message translates to:
  /// **'Active Energy'**
  String get activeEnergy;

  /// No description provided for @distance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get distance;

  /// No description provided for @heartRate.
  ///
  /// In en, this message translates to:
  /// **'Heart Rate'**
  String get heartRate;

  /// No description provided for @sleepDuration.
  ///
  /// In en, this message translates to:
  /// **'Sleep Duration'**
  String get sleepDuration;

  /// No description provided for @backupAndExport.
  ///
  /// In en, this message translates to:
  /// **'Backup & Export'**
  String get backupAndExport;

  /// No description provided for @initializationError.
  ///
  /// In en, this message translates to:
  /// **'Initialization Error'**
  String get initializationError;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @initializingBackupService.
  ///
  /// In en, this message translates to:
  /// **'Initializing backup service...'**
  String get initializingBackupService;

  /// No description provided for @creatingFullBackup.
  ///
  /// In en, this message translates to:
  /// **'Creating full backup...'**
  String get creatingFullBackup;

  /// No description provided for @backupCreatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Backup created and shared successfully!'**
  String get backupCreatedSuccessfully;

  /// No description provided for @errorCreatingBackup.
  ///
  /// In en, this message translates to:
  /// **'Error creating backup'**
  String get errorCreatingBackup;

  /// No description provided for @selectingBackupFile.
  ///
  /// In en, this message translates to:
  /// **'Selecting backup file...'**
  String get selectingBackupFile;

  /// No description provided for @backupRestoredSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Backup restored successfully!'**
  String get backupRestoredSuccessfully;

  /// No description provided for @errorRestoringBackup.
  ///
  /// In en, this message translates to:
  /// **'Error restoring backup'**
  String get errorRestoringBackup;

  /// No description provided for @backup.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get backup;

  /// No description provided for @backupDescription.
  ///
  /// In en, this message translates to:
  /// **'Create a complete backup of all your BioSage data including health metrics, experiments, documents, and settings.'**
  String get backupDescription;

  /// No description provided for @createFullBackup.
  ///
  /// In en, this message translates to:
  /// **'Create Full Backup'**
  String get createFullBackup;

  /// No description provided for @restoreBackup.
  ///
  /// In en, this message translates to:
  /// **'Restore Backup'**
  String get restoreBackup;

  /// No description provided for @exportData.
  ///
  /// In en, this message translates to:
  /// **'Export Data'**
  String get exportData;

  /// No description provided for @exportDataDescription.
  ///
  /// In en, this message translates to:
  /// **'Export specific data types in JSON or CSV format for analysis or sharing with healthcare providers.'**
  String get exportDataDescription;

  /// No description provided for @healthData.
  ///
  /// In en, this message translates to:
  /// **'Health Data'**
  String get healthData;

  /// No description provided for @healthDataDescription.
  ///
  /// In en, this message translates to:
  /// **'Steps, heart rate, sleep, and other health metrics'**
  String get healthDataDescription;

  /// No description provided for @experimentsData.
  ///
  /// In en, this message translates to:
  /// **'Experiments'**
  String get experimentsData;

  /// No description provided for @experimentsDataDescription.
  ///
  /// In en, this message translates to:
  /// **'Health interventions, logs, and correlations'**
  String get experimentsDataDescription;

  /// No description provided for @documentsData.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get documentsData;

  /// No description provided for @documentsDataDescription.
  ///
  /// In en, this message translates to:
  /// **'Document metadata and information'**
  String get documentsDataDescription;

  /// No description provided for @userProfile.
  ///
  /// In en, this message translates to:
  /// **'User Profile'**
  String get userProfile;

  /// No description provided for @userProfileDescription.
  ///
  /// In en, this message translates to:
  /// **'Personal information and settings'**
  String get userProfileDescription;

  /// No description provided for @privacyNotice.
  ///
  /// In en, this message translates to:
  /// **'Privacy Notice'**
  String get privacyNotice;

  /// No description provided for @privacyNoticeText.
  ///
  /// In en, this message translates to:
  /// **'• All data remains on your device during export\n• Backups are created locally and shared through your chosen method\n• No data is sent to external servers during backup/export\n• You control where your exported data is stored and shared'**
  String get privacyNoticeText;

  /// No description provided for @json.
  ///
  /// In en, this message translates to:
  /// **'JSON'**
  String get json;

  /// No description provided for @csv.
  ///
  /// In en, this message translates to:
  /// **'CSV'**
  String get csv;

  /// No description provided for @reportGeneratedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Report generated successfully'**
  String get reportGeneratedSuccessfully;

  /// No description provided for @errorGeneratingReport.
  ///
  /// In en, this message translates to:
  /// **'Error generating report'**
  String get errorGeneratingReport;

  /// No description provided for @initializingReportsService.
  ///
  /// In en, this message translates to:
  /// **'Initializing reports service...'**
  String get initializingReportsService;

  /// No description provided for @weeklyOverallReport.
  ///
  /// In en, this message translates to:
  /// **'Weekly Overall Report'**
  String get weeklyOverallReport;

  /// No description provided for @monthlyFitnessReport.
  ///
  /// In en, this message translates to:
  /// **'Monthly Fitness Report'**
  String get monthlyFitnessReport;

  /// No description provided for @monthlySleepReport.
  ///
  /// In en, this message translates to:
  /// **'Monthly Sleep Report'**
  String get monthlySleepReport;

  /// No description provided for @monthlyCardiovascularReport.
  ///
  /// In en, this message translates to:
  /// **'Monthly Cardiovascular Report'**
  String get monthlyCardiovascularReport;

  /// No description provided for @quarterlyOverallReport.
  ///
  /// In en, this message translates to:
  /// **'Quarterly Overall Report'**
  String get quarterlyOverallReport;

  /// No description provided for @experimentsReport.
  ///
  /// In en, this message translates to:
  /// **'Experiments Report'**
  String get experimentsReport;

  /// No description provided for @noReportsYet.
  ///
  /// In en, this message translates to:
  /// **'No reports generated yet'**
  String get noReportsYet;

  /// No description provided for @tapToGenerateFirstReport.
  ///
  /// In en, this message translates to:
  /// **'Tap the + button to generate your first health report'**
  String get tapToGenerateFirstReport;

  /// No description provided for @generateWeeklyReport.
  ///
  /// In en, this message translates to:
  /// **'Generate Weekly Report'**
  String get generateWeeklyReport;

  /// No description provided for @keyMetrics.
  ///
  /// In en, this message translates to:
  /// **'key metrics'**
  String get keyMetrics;

  /// No description provided for @generated.
  ///
  /// In en, this message translates to:
  /// **'Generated'**
  String get generated;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'yesterday'**
  String get yesterday;

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'days ago'**
  String get daysAgo;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['cs', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'cs':
      return AppLocalizationsCs();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
