import 'package:flutter/material.dart';
import '../../services/proactive_data_service.dart';
import '../../services/advanced_features_service.dart';
import '../../data/local/app_database.dart';
import 'quick_data_entry_card.dart';
import 'blood_pressure_entry_card.dart';

/// Widget that displays proactive data collection prompts on the home screen
class ProactivePromptsCard extends StatefulWidget {
  const ProactivePromptsCard({super.key});

  @override
  State<ProactivePromptsCard> createState() => _ProactivePromptsCardState();
}

class _ProactivePromptsCardState extends State<ProactivePromptsCard> {
  late final AppDatabase _database = AppDatabase.instance;
  late final AdvancedFeaturesService _advancedFeatures =
      AdvancedFeaturesService(_database);
  late final ProactiveDataService _proactiveData;

  List<DataCollectionPrompt> _activePrompts = [];
  bool _isLoading = true;
  bool _isEnabled = false;

  @override
  void initState() {
    super.initState();
    _proactiveData = ProactiveDataService(_database, _advancedFeatures);
    _loadPrompts();
  }

  Future<void> _loadPrompts() async {
    try {
      _isEnabled = await _proactiveData.isEnabled;

      if (_isEnabled) {
        // Get categories that need attention instead of active prompts
        final categoriesNeedingAttention = await _proactiveData
            .getCategoriesNeedingAttention();

        // Convert categories to simple prompt objects for display
        _activePrompts = categoriesNeedingAttention
            .map(
              (category) => DataCollectionPrompt(
                id: category.hashCode, // Simple ID based on category name
                category: category,
                enabled: true,
                frequency: 'smart',
                dismissCount: 0,
                createdAt: DateTime.now(),
                updatedAt: DateTime.now(),
              ),
            )
            .toList();
      }

      setState(() => _isLoading = false);
    } catch (e) {
      print('Error loading proactive prompts: $e');
      setState(() => _isLoading = false);
    }
  }

  Future<void> _handlePromptAction(
    DataCollectionPrompt prompt,
    String action,
  ) async {
    try {
      if (action == 'dismiss') {
        await _proactiveData.markPromptDismissed(prompt.category);
      } else if (action == 'quick_entry') {
        // Show quick entry dialog
        await _showQuickEntryDialog(prompt);
      }

      // Reload prompts
      await _loadPrompts();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  Future<void> _showQuickEntryDialog(DataCollectionPrompt prompt) async {
    await showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Quick Entry: ${_getCategoryDisplayName(prompt.category)}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              // Show appropriate entry widget based on category
              if (prompt.category == 'blood_pressure')
                BloodPressureEntryCard(
                  onValueEntered: (systolic, diastolic, method) async {
                    await _proactiveData.markDataEntered(prompt.category);
                    if (mounted) Navigator.of(context).pop();
                  },
                )
              else
                QuickDataEntryCard(
                  dataType: prompt.category,
                  title: _getCategoryDisplayName(prompt.category),
                  unit: _getCategoryUnit(prompt.category),
                  icon: _getCategoryIcon(prompt.category),
                  minValue: _getCategoryMinValue(prompt.category),
                  maxValue: _getCategoryMaxValue(prompt.category),
                  onValueEntered: (value, method) async {
                    await _proactiveData.markDataEntered(prompt.category);
                    if (mounted) Navigator.of(context).pop();
                  },
                ),

              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getCategoryDisplayName(String category) {
    switch (category) {
      case 'weight':
        return 'Weight';
      case 'blood_pressure':
        return 'Blood Pressure';
      case 'blood_glucose':
        return 'Blood Glucose';
      case 'hydration':
        return 'Hydration';
      case 'sleep':
        return 'Sleep';
      case 'exercise':
        return 'Exercise';
      case 'mood':
        return 'Mood';
      case 'medication':
        return 'Medication';
      default:
        return category;
    }
  }

  String _getCategoryUnit(String category) {
    switch (category) {
      case 'weight':
        return 'kg';
      case 'blood_glucose':
        return 'mg/dL';
      case 'hydration':
        return 'L';
      case 'sleep':
        return 'hours';
      case 'exercise':
        return 'minutes';
      case 'mood':
        return '/10';
      default:
        return '';
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'weight':
        return Icons.monitor_weight;
      case 'blood_pressure':
        return Icons.favorite;
      case 'blood_glucose':
        return Icons.bloodtype;
      case 'hydration':
        return Icons.water_drop;
      case 'sleep':
        return Icons.bedtime;
      case 'exercise':
        return Icons.fitness_center;
      case 'mood':
        return Icons.sentiment_satisfied;
      case 'medication':
        return Icons.medication;
      default:
        return Icons.health_and_safety;
    }
  }

  double? _getCategoryMinValue(String category) {
    switch (category) {
      case 'weight':
        return 30.0;
      case 'blood_glucose':
        return 50.0;
      case 'hydration':
        return 0.0;
      case 'sleep':
        return 0.0;
      case 'exercise':
        return 0.0;
      case 'mood':
        return 1.0;
      default:
        return null;
    }
  }

  double? _getCategoryMaxValue(String category) {
    switch (category) {
      case 'weight':
        return 300.0;
      case 'blood_glucose':
        return 500.0;
      case 'hydration':
        return 10.0;
      case 'sleep':
        return 24.0;
      case 'exercise':
        return 480.0;
      case 'mood':
        return 10.0;
      default:
        return null;
    }
  }

  Color _getPromptTypeColor(String type) {
    switch (type) {
      case 'reminder':
        return Colors.blue;
      case 'encouragement':
        return Colors.green;
      case 'insight':
        return Colors.purple;
      case 'goal':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  IconData _getPromptTypeIcon(String type) {
    switch (type) {
      case 'reminder':
        return Icons.schedule;
      case 'encouragement':
        return Icons.thumb_up;
      case 'insight':
        return Icons.lightbulb;
      case 'goal':
        return Icons.flag;
      default:
        return Icons.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_isEnabled || _isLoading) {
      return const SizedBox.shrink();
    }

    if (_activePrompts.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      margin: const EdgeInsets.all(16),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.psychology, color: Colors.teal, size: 24),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'Health Check-ins',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                Text(
                  '${_activePrompts.length} prompt${_activePrompts.length == 1 ? '' : 's'}',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Display prompts
            ..._activePrompts.map(
              (prompt) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _getPromptTypeColor('reminder').withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: _getPromptTypeColor(
                      'reminder',
                    ).withValues(alpha: 0.3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          _getPromptTypeIcon('reminder'),
                          size: 16,
                          color: _getPromptTypeColor('reminder'),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            'Time to update your ${prompt.category.replaceAll('_', ' ')}!',
                            style: const TextStyle(fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () =>
                              _handlePromptAction(prompt, 'dismiss'),
                          child: const Text('Later'),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () =>
                              _handlePromptAction(prompt, 'quick_entry'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Quick Entry'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
