import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:biosage/l10n/app_localizations.dart';
import 'package:biosage/main.dart';
import 'package:biosage/services/background_sync_service.dart';
import 'package:biosage/data/local/app_database.dart';
import 'package:biosage/ui/profile/profile_setup_screen.dart';
import 'advanced_features_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _storage = const FlutterSecureStorage();
  final _apiKeyCtrl = TextEditingController();
  final _temperatureCtrl = TextEditingController();
  final _maxTokensCtrl = TextEditingController();
  late final AppDatabase _database = AppDatabase.instance;
  String _localeSel = 'system';
  String _model = 'gpt-4o-mini';
  bool _backgroundSyncEnabled = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final key = await _storage.read(key: 'openai_api_key');
    final model = await _storage.read(key: 'openai_model');
    final temperature = await _storage.read(key: 'openai_temperature');
    final maxTokens = await _storage.read(key: 'openai_max_tokens');
    final appLocale = await _storage.read(key: 'app_locale');
    final bgSync = await _storage.read(key: 'background_sync_enabled');

    // Valid model options
    const validModels = ['gpt-4o-mini', 'gpt-4o'];
    // Valid locale options
    const validLocales = ['system', 'en', 'cs'];

    setState(() {
      _apiKeyCtrl.text = key ?? '';
      _temperatureCtrl.text = temperature ?? '0.7';
      _maxTokensCtrl.text = maxTokens ?? '2000';
      // Ensure model is valid, fallback to default if not
      _model = (model != null && validModels.contains(model))
          ? model
          : 'gpt-4o-mini';
      // Ensure locale is valid, fallback to system if not
      final locale = (appLocale == null || appLocale.isEmpty)
          ? 'system'
          : appLocale;
      _localeSel = validLocales.contains(locale) ? locale : 'system';
      _backgroundSyncEnabled = bgSync == 'true';
    });
  }

  Future<void> _save() async {
    await _storage.write(key: 'openai_api_key', value: _apiKeyCtrl.text.trim());
    await _storage.write(key: 'openai_model', value: _model);
    await _storage.write(
      key: 'openai_temperature',
      value: _temperatureCtrl.text.trim(),
    );
    await _storage.write(
      key: 'openai_max_tokens',
      value: _maxTokensCtrl.text.trim(),
    );
    await _storage.write(
      key: 'background_sync_enabled',
      value: _backgroundSyncEnabled.toString(),
    );

    // Update background sync schedule
    if (_backgroundSyncEnabled) {
      await BackgroundSyncService.schedulePeriodicSync();
    } else {
      await BackgroundSyncService.cancelPeriodicSync();
    }

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.saved)),
      );
    }
  }

  Future<void> _setLocale(String v) async {
    setState(() => _localeSel = v);
    if (v == 'system') {
      await _storage.delete(key: 'app_locale');
      bioSageAppKey.currentState?.setLocaleCode(null);
    } else {
      await _storage.write(key: 'app_locale', value: v);
      bioSageAppKey.currentState?.setLocaleCode(v);
    }
  }

  @override
  void dispose() {
    _apiKeyCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(t.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Profile Setup
          Card(
            child: ListTile(
              leading: const Icon(Icons.person),
              title: Text(t.profileSetup),
              subtitle: Text(t.profileSetupSubtitle),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) =>
                        ProfileSetupScreen(database: _database),
                  ),
                );
              },
            ),
          ),

          // Advanced Features
          Card(
            child: ListTile(
              leading: const Icon(Icons.auto_awesome, color: Colors.teal),
              title: const Text('Advanced Features'),
              subtitle: const Text(
                'AI-powered health features and integrations',
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (ctx) => const AdvancedFeaturesScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),

          // Backup & Export
          Card(
            child: ListTile(
              leading: const Icon(Icons.backup),
              title: Text(t.backupExport),
              subtitle: Text(t.backupExportSubtitle),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () => context.push('/backup'),
            ),
          ),
          const SizedBox(height: 16),

          Text(t.apiKeyLabel),
          const SizedBox(height: 8),
          TextField(
            controller: _apiKeyCtrl,
            obscureText: true,
            decoration: const InputDecoration(border: OutlineInputBorder()),
          ),
          const SizedBox(height: 16),
          Text(t.modelLabel),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: ['gpt-4o-mini', 'gpt-4o'].contains(_model)
                ? _model
                : null,
            items: [
              DropdownMenuItem(value: 'gpt-4o-mini', child: Text(t.gptMini)),
              DropdownMenuItem(value: 'gpt-4o', child: Text(t.gpt4o)),
            ],
            onChanged: (v) => setState(() => _model = v ?? 'gpt-4o-mini'),
            decoration: const InputDecoration(border: OutlineInputBorder()),
          ),
          const SizedBox(height: 16),

          Text(t.temperature),
          const SizedBox(height: 8),
          TextField(
            controller: _temperatureCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              border: const OutlineInputBorder(),
              hintText: t.temperatureHint,
            ),
          ),
          const SizedBox(height: 16),

          Text(t.maxTokens),
          const SizedBox(height: 8),
          TextField(
            controller: _maxTokensCtrl,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              border: const OutlineInputBorder(),
              hintText: t.maxTokensHint,
            ),
          ),
          const SizedBox(height: 16),

          Text(t.language),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: ['system', 'en', 'cs'].contains(_localeSel)
                ? _localeSel
                : null,
            items: [
              DropdownMenuItem(value: 'system', child: Text(t.systemDefault)),
              DropdownMenuItem(value: 'en', child: Text(t.english)),
              DropdownMenuItem(value: 'cs', child: Text(t.czech)),
            ],
            onChanged: (v) {
              if (v != null) _setLocale(v);
            },
            decoration: const InputDecoration(border: OutlineInputBorder()),
          ),
          const SizedBox(height: 24),

          // Background Sync Toggle
          SwitchListTile(
            title: Text(t.backgroundHealthSync),
            subtitle: Text(t.backgroundHealthSyncSubtitle),
            value: _backgroundSyncEnabled,
            onChanged: (value) =>
                setState(() => _backgroundSyncEnabled = value),
          ),
          const SizedBox(height: 24),

          FilledButton(onPressed: _save, child: Text(t.save)),
        ],
      ),
    );
  }
}
