import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:biosage/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'ui/home/home_screen.dart';
import 'ui/settings/settings_screen.dart';
import 'ui/permissions/permissions_screen.dart';
import 'ui/documents/documents_screen.dart';
import 'ui/assistant/assistant_screen.dart';
import 'ui/experiments/experiments_screen.dart';
import 'ui/reports/reports_screen.dart';
import 'ui/backup/backup_screen.dart';
import 'services/background_sync_service.dart';

final GlobalKey<BioSageAppState> bioSageAppKey = GlobalKey<BioSageAppState>();

void main() {
  // Initialize background sync service
  BackgroundSyncService.initialize();
  runApp(BioSageApp(key: bioSageAppKey));
}

final _router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (ctx, st) => const HomeScreen()),
    GoRoute(path: '/settings', builder: (ctx, st) => const SettingsScreen()),
    GoRoute(
      path: '/permissions',
      builder: (ctx, st) => const PermissionsScreen(),
    ),
    GoRoute(path: '/documents', builder: (ctx, st) => const DocumentsScreen()),
    GoRoute(path: '/assistant', builder: (ctx, st) => const AssistantScreen()),
    GoRoute(
      path: '/experiments',
      builder: (ctx, st) => const ExperimentsScreen(),
    ),
    GoRoute(path: '/reports', builder: (ctx, st) => const ReportsScreen()),
    GoRoute(path: '/backup', builder: (ctx, st) => const BackupScreen()),
  ],
);

class BioSageApp extends StatefulWidget {
  const BioSageApp({super.key});

  @override
  State<BioSageApp> createState() => BioSageAppState();
}

class BioSageAppState extends State<BioSageApp> {
  Locale? _locale;

  @override
  void initState() {
    super.initState();
    _restoreLocale();
  }

  Future<void> _restoreLocale() async {
    const storage = FlutterSecureStorage();
    final code = await storage.read(key: 'app_locale');
    if (!mounted) return;
    setState(() {
      _locale = (code == null || code.isEmpty) ? null : Locale(code);
    });
  }

  void setLocaleCode(String? code) {
    setState(() {
      _locale = (code == null || code.isEmpty) ? null : Locale(code);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (ctx) => AppLocalizations.of(ctx)!.appTitle,
      locale: _locale,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      routerConfig: _router,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
