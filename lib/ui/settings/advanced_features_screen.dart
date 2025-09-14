import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../../data/local/app_database.dart';
import 'data_collection_config_screen.dart';
import '../../services/advanced_features_service.dart';
import '../../services/health_write_service.dart';
import '../../services/ai_speech_service.dart';

class AdvancedFeaturesScreen extends StatefulWidget {
  const AdvancedFeaturesScreen({super.key});

  @override
  State<AdvancedFeaturesScreen> createState() => _AdvancedFeaturesScreenState();
}

class _AdvancedFeaturesScreenState extends State<AdvancedFeaturesScreen> {
  late final AppDatabase _database = AppDatabase.instance;
  late final AdvancedFeaturesService _advancedFeatures =
      AdvancedFeaturesService(_database);
  late final HealthWriteService _healthWrite = HealthWriteService(
    _database,
    _advancedFeatures,
  );
  late final AISpeechService _aiSpeech = AISpeechService(_advancedFeatures);

  bool _healthkitWriteEnabled = false;
  bool _proactiveCollectionEnabled = false;
  bool _aiSpeechEnabled = false;
  bool _goalTrackingEnabled = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadFeatureStates();
  }

  Future<void> _loadFeatureStates() async {
    setState(() => _loading = true);

    try {
      print('Initializing default configs...');
      await _advancedFeatures.initializeDefaultConfigs();

      print('Loading feature states...');
      _healthkitWriteEnabled = await _advancedFeatures.isFeatureEnabled(
        AdvancedFeaturesService.healthkitWriteFeature,
      );
      _proactiveCollectionEnabled = await _advancedFeatures.isFeatureEnabled(
        AdvancedFeaturesService.proactiveCollectionFeature,
      );
      _aiSpeechEnabled = await _advancedFeatures.isFeatureEnabled(
        AdvancedFeaturesService.aiSpeechFeature,
      );
      _goalTrackingEnabled = await _advancedFeatures.isFeatureEnabled(
        AdvancedFeaturesService.goalTrackingFeature,
      );

      print(
        'Feature states loaded: HealthKit=$_healthkitWriteEnabled, Proactive=$_proactiveCollectionEnabled, AI=$_aiSpeechEnabled, Goals=$_goalTrackingEnabled',
      );
    } catch (e) {
      print('Error loading feature states: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _toggleHealthKitWrite(bool enabled) async {
    try {
      if (enabled) {
        // Show confirmation dialog
        final confirmed = await _showFeatureConfirmationDialog(
          'HealthKit Write Access',
          'This feature allows BioSage to write health data to HealthKit/Health Connect. '
              'This includes weight, blood pressure, glucose, and other metrics you manually enter. '
              'You can control which categories are synced in the configuration.',
        );

        if (!confirmed) return;

        // Enable feature first
        await _advancedFeatures.enableFeature(
          AdvancedFeaturesService.healthkitWriteFeature,
        );

        // Then request permissions
        final permissionsGranted = await _healthWrite.requestWritePermissions();
        if (!permissionsGranted) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Write permissions were not granted. You can enable them later in device settings.',
                ),
              ),
            );
          }
          // Don't return - keep the feature enabled even if permissions weren't granted
        }
      } else {
        await _advancedFeatures.disableFeature(
          AdvancedFeaturesService.healthkitWriteFeature,
        );
      }

      setState(() => _healthkitWriteEnabled = enabled);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error toggling HealthKit write: $e')),
        );
      }
    }
  }

  Future<void> _toggleProactiveCollection(bool enabled) async {
    try {
      print('Toggling proactive collection to: $enabled');
      if (enabled) {
        final confirmed = await _showFeatureConfirmationDialog(
          'Proactive Data Collection',
          'This feature uses AI to analyze your health data patterns and proactively suggest '
              'when to enter missing data. It will send smart notifications and show prompts '
              'on the home screen based on your habits and goals.',
        );

        if (!confirmed) {
          print('User cancelled proactive collection confirmation');
          return;
        }

        print('Enabling proactive collection feature...');
        await _advancedFeatures.enableFeature(
          AdvancedFeaturesService.proactiveCollectionFeature,
        );
        print('Proactive collection feature enabled successfully');
      } else {
        print('Disabling proactive collection feature...');
        await _advancedFeatures.disableFeature(
          AdvancedFeaturesService.proactiveCollectionFeature,
        );
        print('Proactive collection feature disabled successfully');
      }

      setState(() => _proactiveCollectionEnabled = enabled);
      print('UI state updated: _proactiveCollectionEnabled = $enabled');
    } catch (e) {
      print('Error toggling proactive collection: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error toggling proactive collection: $e')),
        );
      }
    }
  }

  Future<void> _toggleAISpeech(bool enabled) async {
    try {
      if (enabled) {
        final confirmed = await _showFeatureConfirmationDialog(
          'AI-Powered Speech Recognition',
          'This feature uses advanced AI to improve speech-to-text accuracy for health data entry. '
              'It includes medical terminology recognition and context-aware processing. '
              'Speech data is processed securely and not stored.',
        );

        if (!confirmed) return;

        // Enable feature first
        await _advancedFeatures.enableFeature(
          AdvancedFeaturesService.aiSpeechFeature,
        );

        // Test speech recognition availability
        final speechInitialized = await _aiSpeech.initialize();
        if (!speechInitialized) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Speech recognition is not available on this device, but feature is enabled',
                ),
              ),
            );
          }
          // Don't return - keep the feature enabled even if speech isn't available
        }
      } else {
        await _advancedFeatures.disableFeature(
          AdvancedFeaturesService.aiSpeechFeature,
        );
        _aiSpeech.dispose();
      }

      setState(() => _aiSpeechEnabled = enabled);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error toggling AI speech: $e')));
      }
    }
  }

  Future<void> _toggleGoalTracking(bool enabled) async {
    try {
      if (enabled) {
        final confirmed = await _showFeatureConfirmationDialog(
          'Goal Tracking & Achievements',
          'This feature enables comprehensive goal tracking with AI-powered insights, '
              'achievement celebrations, and progress visualization. Set daily, weekly, '
              'or custom health goals and get motivated to reach them.',
        );

        if (!confirmed) return;

        await _advancedFeatures.enableFeature(
          AdvancedFeaturesService.goalTrackingFeature,
        );
      } else {
        await _advancedFeatures.disableFeature(
          AdvancedFeaturesService.goalTrackingFeature,
        );
      }

      setState(() => _goalTrackingEnabled = enabled);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error toggling goal tracking: $e')),
        );
      }
    }
  }

  Future<bool> _showFeatureConfirmationDialog(
    String title,
    String description,
  ) async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(title),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(description),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.orange.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Colors.orange.withValues(alpha: 0.3),
                    ),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.orange, size: 20),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Advanced features require additional permissions and may use more battery.',
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('Enable'),
              ),
            ],
          ),
        ) ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    if (_loading) {
      return Scaffold(
        appBar: AppBar(title: const Text('Advanced Features')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Advanced Features'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.blue),
                      SizedBox(width: 8),
                      Text(
                        'About Advanced Features',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Advanced features enhance BioSage with AI-powered capabilities, '
                    'proactive health monitoring, and seamless data integration. '
                    'Each feature can be enabled independently based on your needs.',
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Basic health data reading is always available without enabling these features.',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // HealthKit Write Feature
          _buildFeatureCard(
            title: 'HealthKit Write Access',
            subtitle: 'Write health data to HealthKit/Health Connect',
            icon: Icons.edit,
            enabled: _healthkitWriteEnabled,
            onToggle: _toggleHealthKitWrite,
            description:
                'Allows manual health data entries to be synced to your device\'s health platform.',
          ),

          // Proactive Collection Feature
          _buildFeatureCard(
            title: 'Proactive Data Collection',
            subtitle: 'AI-powered prompts for missing health data',
            icon: Icons.psychology,
            enabled: _proactiveCollectionEnabled,
            onToggle: _toggleProactiveCollection,
            description:
                'Smart notifications and home screen prompts based on your health patterns.',
            configAction: _proactiveCollectionEnabled
                ? () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const DataCollectionConfigScreen(),
                    ),
                  )
                : null,
          ),

          // AI Speech Feature
          _buildFeatureCard(
            title: 'AI Speech Recognition',
            subtitle: 'Enhanced voice input with medical terminology',
            icon: Icons.mic,
            enabled: _aiSpeechEnabled,
            onToggle: _toggleAISpeech,
            description:
                'High-accuracy voice input for health data with AI-powered processing.',
          ),

          // Goal Tracking Feature
          _buildFeatureCard(
            title: 'Goal Tracking & Achievements',
            subtitle: 'Comprehensive health goal management',
            icon: Icons.flag,
            enabled: _goalTrackingEnabled,
            onToggle: _toggleGoalTracking,
            description:
                'Set and track health goals with AI insights and achievement celebrations.',
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required bool enabled,
    required Function(bool) onToggle,
    required String description,
    VoidCallback? configAction,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Icon(icon, color: enabled ? Colors.teal : Colors.grey),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
                if (configAction != null)
                  IconButton(
                    onPressed: configAction,
                    icon: const Icon(Icons.settings),
                    tooltip: 'Configure',
                    color: Colors.teal,
                  ),
                Switch(
                  value: enabled,
                  onChanged: onToggle,
                  activeThumbColor: Colors.teal,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: TextStyle(fontSize: 12, color: Colors.grey[700]),
            ),
          ],
        ),
      ),
    );
  }
}
