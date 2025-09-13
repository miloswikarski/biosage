// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get appTitle => 'BioSage';

  @override
  String get homeTitle => 'Dnes';

  @override
  String get settingsTitle => 'Nastavení';

  @override
  String get permissionsTitle => 'Přístupy ke zdraví';

  @override
  String get navHome => 'Domů';

  @override
  String get navSettings => 'Nastavení';

  @override
  String get navPermissions => 'Přístupy';

  @override
  String get apiKeyLabel => 'OpenAI API klíč';

  @override
  String get modelLabel => 'Model';

  @override
  String get save => 'Uložit';

  @override
  String get permissionsRequest => 'Požádat o oprávnění';

  @override
  String get permissionsGranted => 'Oprávnění udělena';

  @override
  String get permissionsPartial => 'Některá oprávnění nebyla udělena';

  @override
  String get language => 'Jazyk';

  @override
  String get systemDefault => 'Výchozí podle systému';

  @override
  String get english => 'Angličtina';

  @override
  String get czech => 'Čeština';

  @override
  String get homeLoadMetrics => 'Načíst ukázková data';

  @override
  String get homeStepsToday => 'Kroky dnes';

  @override
  String get homeAvgHeartRate => 'Průměrná tepová frekvence';

  @override
  String get homeSync7d => 'Synchronizovat posledních 7 dní';

  @override
  String get homeSyncDone => 'Data zdraví synchronizována';

  @override
  String get healthStatusTitle => 'Stav synchronizace zdraví';

  @override
  String get healthStatusLoading => 'Načítání stavu synchronizace...';

  @override
  String get healthStatusLastSync => 'Poslední synchronizace';

  @override
  String get healthStatusRecent => 'Nedávno';

  @override
  String get healthStatusOld => 'Potřebuje aktualizaci';

  @override
  String get healthStatusNever => 'Nikdy nesynchronizováno';

  @override
  String get healthTrendsTitle => 'Trendy zdraví';

  @override
  String get healthTrends7d => '7d';

  @override
  String get healthTrends14d => '14d';

  @override
  String get healthTrends30d => '30d';

  @override
  String get documentsTitle => 'Dokumenty';

  @override
  String get documentsUpload => 'Nahrát dokument';

  @override
  String get documentsEmpty => 'Zatím žádné dokumenty';

  @override
  String get documentsEmptySubtitle =>
      'Nahrajte PDF nebo textové soubory pro začátek';

  @override
  String get assistantTitle => 'AI Asistent';

  @override
  String get assistantEmpty => 'AI Zdravotní Asistent';

  @override
  String get assistantEmptySubtitle =>
      'Zeptejte se mě na vaše zdravotní data, výzkumné otázky nebo biohacking strategie';

  @override
  String get assistantThinking => 'Přemýšlím...';

  @override
  String get assistantInputHint => 'Zeptejte se na vaše zdravotní data...';

  @override
  String get healthTrendsAvgSteps => 'Průměr kroků';

  @override
  String get healthTrendsAvgEnergy => 'Průměr energie';

  @override
  String get healthTrendsAvgDistance => 'Průměr vzdálenosti';

  @override
  String get healthTrendsNoData => 'Žádná data k dispozici';

  @override
  String get experimentsTitle => 'Experimenty';

  @override
  String get experimentsActive => 'Aktivní';

  @override
  String get experimentsCompleted => 'Dokončené';

  @override
  String get experimentsPaused => 'Pozastavené';

  @override
  String get experimentsCancelled => 'Zrušené';

  @override
  String get experimentsEmpty => 'Zatím žádné experimenty';

  @override
  String get experimentsEmptyActive =>
      'Žádné aktivní experimenty\nZačněte sledovat zdravotní intervenci';

  @override
  String get experimentsEmptyCompleted => 'Zatím žádné dokončené experimenty';

  @override
  String get experimentsEmptyPaused => 'Žádné pozastavené experimenty';

  @override
  String get experimentsEmptyCancelled => 'Žádné zrušené experimenty';

  @override
  String get experimentsCreateFirst => 'Vytvořit první experiment';

  @override
  String get experimentsDays => 'dní';

  @override
  String get reportsTitle => 'Zdravotní zprávy';

  @override
  String get reportsGenerate => 'Generovat zprávu';

  @override
  String get documentDetails => 'Detaily dokumentu';

  @override
  String get documentNotes => 'Poznámky';

  @override
  String get generateAINotes => 'Generovat AI poznámky';

  @override
  String get saveNotes => 'Uložit poznámky';

  @override
  String get notesSaved => 'Poznámky úspěšně uloženy';

  @override
  String get addNotesHint =>
      'Přidejte kontextové poznámky, data nebo jiné důležité informace o tomto dokumentu...';

  @override
  String get aiNotesGenerated => 'AI poznámky úspěšně vygenerovány';

  @override
  String get aiNotesGenerationFailed =>
      'Nepodařilo se vygenerovat AI poznámky. Zkontrolujte prosím váš OpenAI API klíč.';

  @override
  String get fileType => 'Typ:';

  @override
  String get fileSize => 'Velikost:';

  @override
  String get uploadedAt => 'Nahráno:';

  @override
  String get processedAt => 'Zpracováno:';

  @override
  String get chunksStored => 'Chunky:';

  @override
  String get quickActions => 'Rychlé akce';

  @override
  String get todaysMetrics => 'Dnešní metriky';

  @override
  String get experiments => 'Experimenty';

  @override
  String get aiAssistant => 'AI Asistent';

  @override
  String get documents => 'Dokumenty';

  @override
  String get healthReports => 'Zdravotní zprávy';

  @override
  String get clearConversation => 'Vymazat konverzaci';

  @override
  String get clearConversationConfirm =>
      'Opravdu chcete vymazat historii konverzace?';

  @override
  String get cancel => 'Zrušit';

  @override
  String get clear => 'Vymazat';

  @override
  String get clearConversationTooltip => 'Vymazat konverzaci';

  @override
  String get error => 'Chyba';

  @override
  String get failedToInitializeAI => 'Nepodařilo se inicializovat AI Asistenta';

  @override
  String get pleaseConfigureAPIKey =>
      'Prosím nakonfigurujte váš OpenAI API klíč v Nastavení';

  @override
  String get goToSettings => 'Přejít do Nastavení';

  @override
  String get initializingAI => 'Inicializace AI Asistenta...';

  @override
  String get howAreMyStepsTrending => 'Jak se vyvíjejí moje kroky?';

  @override
  String get analyzeMySleepPatterns => 'Analyzuj moje vzorce spánku';

  @override
  String get heartRateInsights => 'Poznatky o tepové frekvenci';

  @override
  String get supplementRecommendations => 'Doporučení doplňků';

  @override
  String get docPrefix => 'Dok:';

  @override
  String get emptyResponse => 'Prázdná odpověď';

  @override
  String get markdownRenderingFailed =>
      'Poznámka: Vykreslování markdown selhalo';

  @override
  String get profileSetup => 'Nastavení profilu';

  @override
  String get profileSetupSubtitle =>
      'Nastavte své základní informace pro lepší AI poznatky';

  @override
  String get backupExport => 'Zálohování a export';

  @override
  String get backupExportSubtitle =>
      'Vytvořte zálohy a exportujte svá zdravotní data';

  @override
  String get gptMini => 'GPT-4o mini';

  @override
  String get gpt4o => 'GPT-4o';

  @override
  String get temperature => 'Teplota (0.0 - 2.0)';

  @override
  String get temperatureHint => '0.7';

  @override
  String get maxTokens => 'Max tokenů (1 - 4000)';

  @override
  String get maxTokensHint => '2000';

  @override
  String get backgroundHealthSync => 'Synchronizace zdraví na pozadí';

  @override
  String get backgroundHealthSyncSubtitle =>
      'Automaticky synchronizovat zdravotní data každých 6 hodin';

  @override
  String get saved => 'Uloženo';

  @override
  String get createExperiment => 'Vytvořit experiment';

  @override
  String get title => 'Název';

  @override
  String get titleHint => 'např. Suplementace vitamínu D3';

  @override
  String get pleaseEnterTitle => 'Prosím zadejte název';

  @override
  String get description => 'Popis';

  @override
  String get descriptionHint => 'Popište cíle a metodiku vašeho experimentu';

  @override
  String get pleaseEnterDescription => 'Prosím zadejte popis';

  @override
  String get category => 'Kategorie';

  @override
  String get startDate => 'Datum začátku';

  @override
  String get dosage => 'Dávkování (volitelné)';

  @override
  String get dosageHint => 'např. 2000 IU, 500mg, 1 tableta';

  @override
  String get frequency => 'Frekvence (volitelné)';

  @override
  String get frequencyHint => 'např. Denně, Dvakrát denně, Obden';

  @override
  String get metricsToTrack => 'Metriky ke sledování';

  @override
  String get notes => 'Poznámky (volitelné)';

  @override
  String get notesHint => 'Další poznámky k tomuto experimentu';

  @override
  String get experimentCreatedSuccessfully => 'Experiment úspěšně vytvořen!';

  @override
  String get errorCreatingExperiment => 'Chyba při vytváření experimentu';

  @override
  String get errorLoadingExperiments => 'Chyba při načítání experimentů';

  @override
  String get started => 'Začato';

  @override
  String get supplement => 'Doplněk';

  @override
  String get medication => 'Lék';

  @override
  String get lifestyle => 'Životní styl';

  @override
  String get diet => 'Dieta';

  @override
  String get exercise => 'Cvičení';

  @override
  String get sleep => 'Spánek';

  @override
  String get steps => 'Kroky';

  @override
  String get activeEnergy => 'Aktivní energie';

  @override
  String get distance => 'Vzdálenost';

  @override
  String get heartRate => 'Tepová frekvence';

  @override
  String get sleepDuration => 'Délka spánku';

  @override
  String get backupAndExport => 'Zálohování a export';

  @override
  String get initializationError => 'Chyba inicializace';

  @override
  String get retry => 'Zkusit znovu';

  @override
  String get initializingBackupService => 'Inicializace služby zálohování...';

  @override
  String get creatingFullBackup => 'Vytváření úplné zálohy...';

  @override
  String get backupCreatedSuccessfully => 'Záloha vytvořena a úspěšně sdílena!';

  @override
  String get errorCreatingBackup => 'Chyba při vytváření zálohy';

  @override
  String get selectingBackupFile => 'Výběr souboru zálohy...';

  @override
  String get backupRestoredSuccessfully => 'Záloha úspěšně obnovena!';

  @override
  String get errorRestoringBackup => 'Chyba při obnovování zálohy';

  @override
  String get backup => 'Záloha';

  @override
  String get backupDescription =>
      'Vytvořte úplnou zálohu všech vašich dat BioSage včetně zdravotních metrik, experimentů, dokumentů a nastavení.';

  @override
  String get createFullBackup => 'Vytvořit úplnou zálohu';

  @override
  String get restoreBackup => 'Obnovit zálohu';

  @override
  String get exportData => 'Exportovat data';

  @override
  String get exportDataDescription =>
      'Exportujte konkrétní typy dat ve formátu JSON nebo CSV pro analýzu nebo sdílení s poskytovateli zdravotní péče.';

  @override
  String get healthData => 'Zdravotní data';

  @override
  String get healthDataDescription =>
      'Kroky, tepová frekvence, spánek a další zdravotní metriky';

  @override
  String get experimentsData => 'Experimenty';

  @override
  String get experimentsDataDescription =>
      'Zdravotní intervence, záznamy a korelace';

  @override
  String get documentsData => 'Dokumenty';

  @override
  String get documentsDataDescription => 'Metadata dokumentů a informace';

  @override
  String get userProfile => 'Uživatelský profil';

  @override
  String get userProfileDescription => 'Osobní informace a nastavení';

  @override
  String get privacyNotice => 'Oznámení o ochraně soukromí';

  @override
  String get privacyNoticeText =>
      '• Všechna data zůstávají na vašem zařízení během exportu\n• Zálohy jsou vytvářeny lokálně a sdíleny vámi zvoleným způsobem\n• Žádná data nejsou odesílána na externí servery během zálohování/exportu\n• Kontrolujete, kde jsou vaše exportovaná data uložena a sdílena';

  @override
  String get json => 'JSON';

  @override
  String get csv => 'CSV';

  @override
  String get reportGeneratedSuccessfully => 'Zpráva úspěšně vygenerována';

  @override
  String get errorGeneratingReport => 'Chyba při generování zprávy';

  @override
  String get initializingReportsService => 'Inicializace služby zpráv...';

  @override
  String get weeklyOverallReport => 'Týdenní celková zpráva';

  @override
  String get monthlyFitnessReport => 'Měsíční zpráva o kondici';

  @override
  String get monthlySleepReport => 'Měsíční zpráva o spánku';

  @override
  String get monthlyCardiovascularReport => 'Měsíční kardiovaskulární zpráva';

  @override
  String get quarterlyOverallReport => 'Čtvrtletní celková zpráva';

  @override
  String get experimentsReport => 'Zpráva o experimentech';

  @override
  String get noReportsYet => 'Zatím žádné zprávy';

  @override
  String get tapToGenerateFirstReport =>
      'Klepněte na tlačítko + pro vygenerování první zdravotní zprávy';

  @override
  String get generateWeeklyReport => 'Generovat týdenní zprávu';

  @override
  String get keyMetrics => 'klíčových metrik';

  @override
  String get generated => 'Vygenerováno';

  @override
  String get today => 'dnes';

  @override
  String get yesterday => 'včera';

  @override
  String get daysAgo => 'dní zpět';
}
