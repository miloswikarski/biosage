import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../services/advanced_features_service.dart';
import '../../services/health_write_service.dart';
import '../../services/ai_speech_service.dart';
import '../../data/local/app_database.dart';

/// Quick data entry card for health metrics
class QuickDataEntryCard extends StatefulWidget {
  final String dataType;
  final String title;
  final String unit;
  final IconData icon;
  final double? minValue;
  final double? maxValue;
  final double? defaultValue;
  final int? decimalPlaces;
  final Function(double value, String method)? onValueEntered;

  const QuickDataEntryCard({
    super.key,
    required this.dataType,
    required this.title,
    required this.unit,
    required this.icon,
    this.minValue,
    this.maxValue,
    this.defaultValue,
    this.decimalPlaces = 1,
    this.onValueEntered,
  });

  @override
  State<QuickDataEntryCard> createState() => _QuickDataEntryCardState();
}

class _QuickDataEntryCardState extends State<QuickDataEntryCard> {
  late final AppDatabase _database = AppDatabase.instance;
  late final AdvancedFeaturesService _advancedFeatures =
      AdvancedFeaturesService(_database);
  late final HealthWriteService _healthWrite = HealthWriteService(
    _database,
    _advancedFeatures,
  );
  late final AISpeechService _aiSpeech = AISpeechService(_advancedFeatures);

  final TextEditingController _controller = TextEditingController();
  bool _isListening = false;
  bool _aiSpeechEnabled = false;
  bool _healthWriteEnabled = false;
  double? _currentValue;

  @override
  void initState() {
    super.initState();
    _loadFeatureStates();
    if (widget.defaultValue != null) {
      _currentValue = widget.defaultValue;
      _controller.text = _formatValue(widget.defaultValue!);
    }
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

  String _formatValue(double value) {
    return value.toStringAsFixed(widget.decimalPlaces ?? 1);
  }

  void _onValueChanged(String text) {
    final value = double.tryParse(text);
    if (value != null) {
      if (widget.minValue != null && value < widget.minValue!) return;
      if (widget.maxValue != null && value > widget.maxValue!) return;

      setState(() => _currentValue = value);
    }
  }

  Future<void> _startVoiceInput() async {
    if (!_aiSpeechEnabled || _isListening) return;

    setState(() => _isListening = true);

    try {
      await _aiSpeech.startListening(
        healthDataContext: widget.dataType,
        onResult: (text) async {
          setState(() => _isListening = false);

          // Try to parse health data from speech
          final healthData = await _aiSpeech.parseHealthData(
            text,
            widget.dataType,
          );

          if (healthData != null && healthData['value'] != null) {
            final value = (healthData['value'] as num).toDouble();
            _controller.text = _formatValue(value);
            _onValueChanged(_controller.text);

            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Voice input: ${_formatValue(value)} ${widget.unit}',
                  ),
                  backgroundColor: Colors.green,
                ),
              );
            }
          } else {
            // Fallback: try to extract numbers from text
            final numbers = RegExp(r'\d+\.?\d*').allMatches(text);
            if (numbers.isNotEmpty) {
              final value = double.tryParse(numbers.first.group(0)!);
              if (value != null) {
                _controller.text = _formatValue(value);
                _onValueChanged(_controller.text);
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

  Future<void> _saveValue() async {
    if (_currentValue == null) return;

    try {
      bool success = false;

      // Write to HealthKit if enabled
      if (_healthWriteEnabled) {
        switch (widget.dataType) {
          case 'weight':
            success = await _healthWrite.writeWeight(_currentValue!);
            break;
          case 'blood_glucose':
            success = await _healthWrite.writeBloodGlucose(_currentValue!);
            break;
          case 'hydration':
            success = await _healthWrite.writeHydration(_currentValue!);
            break;
          default:
            success = true; // For other types, just save locally
        }
      } else {
        success = true; // Save locally only
      }

      if (success) {
        widget.onValueEntered?.call(_currentValue!, 'manual');

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '${widget.title}: ${_formatValue(_currentValue!)} ${widget.unit} saved',
              ),
              backgroundColor: Colors.green,
            ),
          );
        }

        // Clear the input
        _controller.clear();
        setState(() => _currentValue = null);
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Failed to save data'),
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
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(widget.icon, color: Colors.teal, size: 24),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                    ],
                    decoration: InputDecoration(
                      hintText: 'Enter ${widget.title.toLowerCase()}',
                      suffixText: widget.unit,
                      border: const OutlineInputBorder(),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    onChanged: _onValueChanged,
                  ),
                ),
                const SizedBox(width: 8),

                // Voice input button
                if (_aiSpeechEnabled)
                  IconButton(
                    onPressed: _isListening ? null : _startVoiceInput,
                    icon: Icon(
                      _isListening ? Icons.mic : Icons.mic_none,
                      color: _isListening ? Colors.red : Colors.teal,
                    ),
                    tooltip: 'Voice input',
                  ),

                // Save button
                ElevatedButton(
                  onPressed: _currentValue != null ? _saveValue : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Save'),
                ),
              ],
            ),

            // Value range hint
            if (widget.minValue != null || widget.maxValue != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'Range: ${widget.minValue ?? '?'} - ${widget.maxValue ?? '?'} ${widget.unit}',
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
                      'Listening...',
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
    _controller.dispose();
    _aiSpeech.dispose();
    super.dispose();
  }
}
