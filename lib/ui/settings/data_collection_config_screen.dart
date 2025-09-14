import 'package:flutter/material.dart';
import '../../services/advanced_features_service.dart';
import '../../services/proactive_data_service.dart';
import '../../data/local/app_database.dart';

/// Configuration screen for proactive data collection
class DataCollectionConfigScreen extends StatefulWidget {
  const DataCollectionConfigScreen({super.key});

  @override
  State<DataCollectionConfigScreen> createState() =>
      _DataCollectionConfigScreenState();
}

class _DataCollectionConfigScreenState
    extends State<DataCollectionConfigScreen> {
  late final AppDatabase _database = AppDatabase.instance;
  late final AdvancedFeaturesService _advancedFeatures =
      AdvancedFeaturesService(_database);
  late final ProactiveDataService _proactiveData;

  bool _isLoading = true;
  bool _proactiveEnabled = false;
  final Map<String, bool> _categoryStates = {};
  Map<String, dynamic> _promptStats = {};

  final List<Map<String, dynamic>> _availableCategories = [
    {
      'id': 'weight',
      'name': 'Weight',
      'description': 'Body weight measurements',
      'icon': Icons.monitor_weight,
      'importance': 'Track weight changes and trends',
    },
    {
      'id': 'blood_pressure',
      'name': 'Blood Pressure',
      'description': 'Systolic and diastolic pressure',
      'icon': Icons.favorite,
      'importance': 'Monitor cardiovascular health',
    },
    {
      'id': 'blood_glucose',
      'name': 'Blood Glucose',
      'description': 'Blood sugar levels',
      'icon': Icons.bloodtype,
      'importance': 'Track glucose patterns',
    },
    {
      'id': 'hydration',
      'name': 'Hydration',
      'description': 'Daily water intake',
      'icon': Icons.water_drop,
      'importance': 'Maintain proper hydration',
    },
    {
      'id': 'sleep',
      'name': 'Sleep',
      'description': 'Sleep duration and quality',
      'icon': Icons.bedtime,
      'importance': 'Monitor sleep patterns',
    },
    {
      'id': 'exercise',
      'name': 'Exercise',
      'description': 'Physical activity and workouts',
      'icon': Icons.fitness_center,
      'importance': 'Track fitness activities',
    },
    {
      'id': 'mood',
      'name': 'Mood',
      'description': 'Emotional well-being',
      'icon': Icons.sentiment_satisfied,
      'importance': 'Monitor mental health',
    },
    {
      'id': 'medication',
      'name': 'Medication',
      'description': 'Medication adherence',
      'icon': Icons.medication,
      'importance': 'Track medication compliance',
    },
  ];

  @override
  void initState() {
    super.initState();
    _proactiveData = ProactiveDataService(_database, _advancedFeatures);
    _loadConfiguration();
  }

  Future<void> _loadConfiguration() async {
    try {
      _proactiveEnabled = await _advancedFeatures.isFeatureEnabled(
        AdvancedFeaturesService.proactiveCollectionFeature,
      );

      final config = await _advancedFeatures.getFeatureConfig(
        AdvancedFeaturesService.proactiveCollectionFeature,
      );

      if (config != null) {
        final enabledCategories = List<String>.from(
          config['enabled_categories'] ?? [],
        );

        for (final category in _availableCategories) {
          _categoryStates[category['id']] = enabledCategories.contains(
            category['id'],
          );
        }
      } else {
        // Default configuration
        for (final category in _availableCategories) {
          _categoryStates[category['id']] = [
            'weight',
            'blood_pressure',
          ].contains(category['id']);
        }
      }

      // Load prompt statistics
      if (_proactiveEnabled) {
        _promptStats = await _proactiveData.getPromptStats();
      }

      setState(() => _isLoading = false);
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading configuration: $e')),
        );
      }
    }
  }

  Future<void> _saveConfiguration() async {
    try {
      final enabledCategories = _categoryStates.entries
          .where((entry) => entry.value)
          .map((entry) => entry.key)
          .toList();

      final configData = {
        'enabled_categories': enabledCategories,
        'prompt_frequency': 'daily',
        'max_prompts_per_day': 3,
        'updated_at': DateTime.now().toIso8601String(),
      };

      await _advancedFeatures.updateFeatureConfig(
        AdvancedFeaturesService.proactiveCollectionFeature,
        configData,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Configuration saved successfully'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving configuration: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _toggleProactiveCollection(bool enabled) async {
    try {
      if (enabled) {
        await _advancedFeatures.enableFeature(
          AdvancedFeaturesService.proactiveCollectionFeature,
        );
      } else {
        await _advancedFeatures.disableFeature(
          AdvancedFeaturesService.proactiveCollectionFeature,
        );
      }

      setState(() => _proactiveEnabled = enabled);

      if (enabled) {
        await _saveConfiguration();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error toggling feature: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Collection Settings'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        actions: [
          if (!_isLoading)
            TextButton(
              onPressed: _saveConfiguration,
              child: const Text('Save', style: TextStyle(color: Colors.white)),
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Main toggle
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.auto_awesome,
                                color: Colors.teal,
                              ),
                              const SizedBox(width: 8),
                              const Expanded(
                                child: Text(
                                  'Proactive Data Collection',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Switch(
                                value: _proactiveEnabled,
                                onChanged: _toggleProactiveCollection,
                                activeThumbColor: Colors.teal,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'AI-powered prompts to help you maintain consistent health data tracking. '
                            'The system analyzes your data patterns and suggests when to log new entries.',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  if (_proactiveEnabled) ...[
                    const SizedBox(height: 16),

                    // Statistics
                    if (_promptStats.isNotEmpty)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Prompt Statistics',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: _StatCard(
                                      title: 'Response Rate',
                                      value:
                                          '${(_promptStats['response_rate'] * 100).toInt()}%',
                                      icon: Icons.trending_up,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: _StatCard(
                                      title: 'Active Prompts',
                                      value:
                                          '${_promptStats['active_prompts']}',
                                      icon: Icons.notifications_active,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                    const SizedBox(height: 16),

                    // Category selection
                    const Text(
                      'Data Categories',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Select which health metrics you want proactive reminders for:',
                      style: TextStyle(color: Colors.grey[600], fontSize: 14),
                    ),
                    const SizedBox(height: 16),

                    // Category cards
                    ..._availableCategories.map(
                      (category) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Card(
                          child: CheckboxListTile(
                            value: _categoryStates[category['id']] ?? false,
                            onChanged: (value) {
                              setState(() {
                                _categoryStates[category['id']] =
                                    value ?? false;
                              });
                            },
                            title: Row(
                              children: [
                                Icon(
                                  category['icon'] as IconData,
                                  color: Colors.teal,
                                ),
                                const SizedBox(width: 8),
                                Text(category['name'] as String),
                              ],
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(category['description'] as String),
                                const SizedBox(height: 4),
                                Text(
                                  category['importance'] as String,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ],
                            ),
                            activeColor: Colors.teal,
                            controlAffinity: ListTileControlAffinity.trailing,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.teal.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.teal.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.teal, size: 24),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.teal,
            ),
          ),
          Text(
            title,
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
