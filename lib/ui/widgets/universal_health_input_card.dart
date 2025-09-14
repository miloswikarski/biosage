import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import '../../services/health_data_mcp_server.dart';
import '../../services/health_write_service.dart';
import '../../services/advanced_features_service.dart';
import '../../services/ai_speech_service.dart';
import '../../data/local/app_database.dart';

/// Universal health data input widget using AI-powered natural language processing
class UniversalHealthInputCard extends StatefulWidget {
  const UniversalHealthInputCard({super.key});

  @override
  State<UniversalHealthInputCard> createState() => _UniversalHealthInputCardState();
}

class _UniversalHealthInputCardState extends State<UniversalHealthInputCard> {
  late final AppDatabase _database = AppDatabase.instance;
  late final AdvancedFeaturesService _advancedFeatures = AdvancedFeaturesService(_database);
  late final HealthWriteService _healthWrite = HealthWriteService(_database, _advancedFeatures);
  late final HealthDataMCPServer _mcpServer = HealthDataMCPServer(_healthWrite, _advancedFeatures);
  late final AISpeechService _aiSpeech = AISpeechService(_advancedFeatures);

  final TextEditingController _inputController = TextEditingController();
  final stt.SpeechToText _speech = stt.SpeechToText();
  
  bool _isProcessing = false;
  bool _isListening = false;
  bool _speechEnabled = false;
  String _lastWords = '';
  String? _resultMessage;
  List<HealthDataWriteResult> _lastResults = [];

  @override
  void initState() {
    super.initState();
    _initSpeech();
  }

  void _initSpeech() async {
    _speechEnabled = await _speech.initialize(
      onStatus: (val) {
        setState(() {
          _isListening = val == 'listening';
        });
      },
      onError: (val) {
        setState(() {
          _isListening = false;
        });
      },
    );
  }

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  /// Start listening for speech input
  void _startListening() async {
    if (!_speechEnabled) return;
    
    await _speech.listen(
      onResult: (val) {
        setState(() {
          _lastWords = val.recognizedWords;
          _inputController.text = _lastWords;
        });
      },
      listenFor: const Duration(seconds: 30),
      pauseFor: const Duration(seconds: 3),
      partialResults: true,
      localeId: 'en_US',
      cancelOnError: true,
      listenMode: stt.ListenMode.confirmation,
    );
  }

  /// Stop listening for speech input
  void _stopListening() async {
    await _speech.stop();
    
    // If we have speech input, enhance it with AI
    if (_lastWords.isNotEmpty) {
      try {
        final enhancedText = await _aiSpeech.enhanceSpeechText(_lastWords);
        setState(() {
          _inputController.text = enhancedText;
        });
      } catch (e) {
        // Keep original text if enhancement fails
        print('Speech enhancement failed: $e');
      }
    }
  }

  /// Process the health input using the MCP server
  void _processHealthInput() async {
    final input = _inputController.text.trim();
    if (input.isEmpty) return;

    setState(() {
      _isProcessing = true;
      _resultMessage = null;
      _lastResults = [];
    });

    try {
      final result = await _mcpServer.processHealthInput(input);
      
      setState(() {
        _resultMessage = result.message;
        _lastResults = result.extractedData;
        _isProcessing = false;
      });

      // Clear input on successful processing
      if (result.success) {
        _inputController.clear();
      }
    } catch (e) {
      setState(() {
        _resultMessage = 'Error processing input: $e';
        _isProcessing = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Icon(
                  Icons.psychology,
                  color: Theme.of(context).primaryColor,
                ),
                const SizedBox(width: 8),
                Text(
                  'AI Health Data Entry',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Tell me about your health data in natural language',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 16),

            // Input field with speech button
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _inputController,
                    decoration: InputDecoration(
                      hintText: 'e.g., "I weigh 75kg and my blood pressure was 120/80"',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                    maxLines: 3,
                    minLines: 1,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _processHealthInput(),
                  ),
                ),
                const SizedBox(width: 8),
                // Speech input button
                Container(
                  decoration: BoxDecoration(
                    color: _isListening 
                      ? Colors.red.withOpacity(0.1)
                      : Theme.of(context).primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    onPressed: _speechEnabled
                      ? (_isListening ? _stopListening : _startListening)
                      : null,
                    icon: Icon(
                      _isListening ? Icons.mic : Icons.mic_none,
                      color: _isListening 
                        ? Colors.red 
                        : Theme.of(context).primaryColor,
                    ),
                    tooltip: _isListening ? 'Stop listening' : 'Start voice input',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Process button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isProcessing ? null : _processHealthInput,
                icon: _isProcessing 
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.send),
                label: Text(_isProcessing ? 'Processing...' : 'Process Health Data'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            // Results section
            if (_resultMessage != null) ...[
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _lastResults.any((r) => r.success)
                    ? Colors.green.withOpacity(0.1)
                    : Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: _lastResults.any((r) => r.success)
                      ? Colors.green.withOpacity(0.3)
                      : Colors.red.withOpacity(0.3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          _lastResults.any((r) => r.success)
                            ? Icons.check_circle
                            : Icons.error,
                          color: _lastResults.any((r) => r.success)
                            ? Colors.green
                            : Colors.red,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _resultMessage!,
                            style: TextStyle(
                              color: _lastResults.any((r) => r.success)
                                ? Colors.green[700]
                                : Colors.red[700],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    
                    // Detailed results
                    if (_lastResults.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      ...(_lastResults.map((result) => Padding(
                        padding: const EdgeInsets.only(left: 28, top: 4),
                        child: Row(
                          children: [
                            Icon(
                              result.success ? Icons.check : Icons.close,
                              size: 16,
                              color: result.success ? Colors.green : Colors.red,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                result.message,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ],
                        ),
                      ))),
                    ],
                  ],
                ),
              ),
            ],

            // Examples section
            const SizedBox(height: 16),
            ExpansionTile(
              title: const Text('Example inputs'),
              children: [
                _buildExampleChip('I weigh 75.5 kg today'),
                _buildExampleChip('My blood pressure was 120/80 this morning'),
                _buildExampleChip('I drank 2 liters of water'),
                _buildExampleChip('Blood glucose is 95 mg/dL'),
                _buildExampleChip('Weight 70kg, BP 115/75, glucose 88'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExampleChip(String example) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: GestureDetector(
        onTap: () {
          _inputController.text = example;
        },
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            example,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).primaryColor,
            ),
          ),
        ),
      ),
    );
  }
}
