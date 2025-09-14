import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../services/advanced_features_service.dart';
import '../../services/health_write_service.dart';
import '../../services/ai_speech_service.dart';
import '../../data/local/app_database.dart';

/// Specialized blood pressure entry card
class BloodPressureEntryCard extends StatefulWidget {
  final Function(int systolic, int diastolic, String method)? onValueEntered;

  const BloodPressureEntryCard({super.key, this.onValueEntered});

  @override
  State<BloodPressureEntryCard> createState() => _BloodPressureEntryCardState();
}

class _BloodPressureEntryCardState extends State<BloodPressureEntryCard> {
  late final AppDatabase _database = AppDatabase.instance;
  late final AdvancedFeaturesService _advancedFeatures =
      AdvancedFeaturesService(_database);
  late final HealthWriteService _healthWrite = HealthWriteService(
    _database,
    _advancedFeatures,
  );
  late final AISpeechService _aiSpeech = AISpeechService(_advancedFeatures);

  final TextEditingController _systolicController = TextEditingController();
  final TextEditingController _diastolicController = TextEditingController();

  bool _isListening = false;
  bool _aiSpeechEnabled = false;
  bool _healthWriteEnabled = false;
  int? _systolic;
  int? _diastolic;

  @override
  void initState() {
    super.initState();
    _loadFeatureStates();
  }

  Future<void> _loadFeatureStates() async {
    _aiSpeechEnabled = await _advancedFeatures.isFeatureEnabled(
      AdvancedFeaturesService.aiSpeechFeature,
    );
    _healthWriteEnabled = await _advancedFeatures.isFeatureEnabled(
      AdvancedFeaturesService.healthkitWriteFeature,
    );

    if (_aiSpeechEnabled) {
      await _aiSpeech.initialize();
    }

    if (mounted) setState(() {});
  }

  void _onSystolicChanged(String text) {
    final value = int.tryParse(text);
    if (value != null && value >= 70 && value <= 250) {
      setState(() => _systolic = value);
    }
  }

  void _onDiastolicChanged(String text) {
    final value = int.tryParse(text);
    if (value != null && value >= 40 && value <= 150) {
      setState(() => _diastolic = value);
    }
  }

  Future<void> _startVoiceInput() async {
    if (!_aiSpeechEnabled || _isListening) return;

    setState(() => _isListening = true);

    try {
      await _aiSpeech.startListening(
        healthDataContext: 'blood_pressure',
        onResult: (text) async {
          setState(() => _isListening = false);

          // Try to parse blood pressure from speech
          final healthData = await _aiSpeech.parseHealthData(
            text,
            'blood_pressure',
          );

          if (healthData != null &&
              healthData['systolic'] != null &&
              healthData['diastolic'] != null) {
            final systolic = (healthData['systolic'] as num).toInt();
            final diastolic = (healthData['diastolic'] as num).toInt();

            _systolicController.text = systolic.toString();
            _diastolicController.text = diastolic.toString();
            _onSystolicChanged(_systolicController.text);
            _onDiastolicChanged(_diastolicController.text);

            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Voice input: $systolic/$diastolic mmHg'),
                  backgroundColor: Colors.green,
                ),
              );
            }
          } else {
            // Fallback: try to extract two numbers from text
            final numbers = RegExp(r'\d+').allMatches(text).toList();
            if (numbers.length >= 2) {
              final systolic = int.tryParse(numbers[0].group(0)!);
              final diastolic = int.tryParse(numbers[1].group(0)!);

              if (systolic != null && diastolic != null) {
                _systolicController.text = systolic.toString();
                _diastolicController.text = diastolic.toString();
                _onSystolicChanged(_systolicController.text);
                _onDiastolicChanged(_diastolicController.text);
              }
            }
          }
        },
        onError: (error) {
          setState(() => _isListening = false);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Voice input error: $error')),
            );
          }
        },
      );
    } catch (e) {
      setState(() => _isListening = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to start voice input: $e')),
        );
      }
    }
  }

  String _getBPCategory(int systolic, int diastolic) {
    if (systolic < 120 && diastolic < 80) return 'Normal';
    if (systolic < 130 && diastolic < 80) return 'Elevated';
    if (systolic < 140 || diastolic < 90) return 'Stage 1 High';
    if (systolic < 180 || diastolic < 120) return 'Stage 2 High';
    return 'Crisis';
  }

  Color _getBPCategoryColor(String category) {
    switch (category) {
      case 'Normal':
        return Colors.green;
      case 'Elevated':
        return Colors.yellow[700]!;
      case 'Stage 1 High':
        return Colors.orange;
      case 'Stage 2 High':
        return Colors.red;
      case 'Crisis':
        return Colors.red[900]!;
      default:
        return Colors.grey;
    }
  }

  Future<void> _saveValue() async {
    if (_systolic == null || _diastolic == null) return;

    try {
      bool success = false;

      // Write to HealthKit if enabled
      if (_healthWriteEnabled) {
        success = await _healthWrite.writeBloodPressure(
          _systolic!,
          _diastolic!,
        );
      } else {
        success = true; // Save locally only
      }

      if (success) {
        widget.onValueEntered?.call(_systolic!, _diastolic!, 'manual');

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Blood Pressure: $_systolic/$_diastolic mmHg saved',
              ),
              backgroundColor: Colors.green,
            ),
          );
        }

        // Clear the inputs
        _systolicController.clear();
        _diastolicController.clear();
        setState(() {
          _systolic = null;
          _diastolic = null;
        });
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Failed to save blood pressure data'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving data: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final canSave = _systolic != null && _diastolic != null;
    final category = canSave ? _getBPCategory(_systolic!, _diastolic!) : '';
    final categoryColor = canSave ? _getBPCategoryColor(category) : Colors.grey;

    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.favorite, color: Colors.red, size: 24),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'Blood Pressure',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
                if (_aiSpeechEnabled)
                  IconButton(
                    onPressed: _isListening ? null : _startVoiceInput,
                    icon: Icon(
                      _isListening ? Icons.mic : Icons.mic_none,
                      color: _isListening ? Colors.red : Colors.teal,
                    ),
                    tooltip: 'Voice input',
                  ),
              ],
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                // Systolic input
                Expanded(
                  child: TextField(
                    controller: _systolicController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: const InputDecoration(
                      labelText: 'Systolic',
                      hintText: '120',
                      suffixText: 'mmHg',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    onChanged: _onSystolicChanged,
                  ),
                ),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    '/',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),

                // Diastolic input
                Expanded(
                  child: TextField(
                    controller: _diastolicController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: const InputDecoration(
                      labelText: 'Diastolic',
                      hintText: '80',
                      suffixText: 'mmHg',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    onChanged: _onDiastolicChanged,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Category indicator and save button
            Row(
              children: [
                if (canSave)
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: categoryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: categoryColor.withOpacity(0.3),
                        ),
                      ),
                      child: Text(
                        category,
                        style: TextStyle(
                          color: categoryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),

                if (canSave) const SizedBox(width: 12),

                ElevatedButton(
                  onPressed: canSave ? _saveValue : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Save'),
                ),
              ],
            ),

            // Range hint
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                'Normal range: 90-120 / 60-80 mmHg',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ),

            // Listening indicator
            if (_isListening)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Row(
                  children: [
                    const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Listening for blood pressure...',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _systolicController.dispose();
    _diastolicController.dispose();
    _aiSpeech.dispose();
    super.dispose();
  }
}
