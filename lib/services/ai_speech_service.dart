import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:openai_dart/openai_dart.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../config/app_config.dart';
import 'advanced_features_service.dart';

/// AI-powered speech recognition service with medical terminology support
class AISpeechService {
  final AdvancedFeaturesService _advancedFeatures;
  final FlutterSecureStorage _storage;

  stt.SpeechToText? _speechToText;
  OpenAIClient? _openAIClient;
  bool _isInitialized = false;
  bool _isListening = false;

  AISpeechService(this._advancedFeatures, {FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  /// Initialize the speech service
  Future<bool> initialize() async {
    try {
      // Initialize basic speech-to-text
      _speechToText = stt.SpeechToText();
      final available = await _speechToText!.initialize(
        onError: (error) => print('Speech recognition error: $error'),
        onStatus: (status) => print('Speech recognition status: $status'),
      );

      if (!available) {
        print('Speech recognition not available');
        return false;
      }

      // Initialize OpenAI client for enhanced processing
      await _initializeOpenAI();

      _isInitialized = true;
      return true;
    } catch (e) {
      print('Error initializing speech service: $e');
      return false;
    }
  }

  /// Initialize OpenAI client for AI-enhanced speech processing
  Future<void> _initializeOpenAI() async {
    String? apiKey = await _storage.read(key: 'openai_api_key');

    if (apiKey == null || apiKey.isEmpty) {
      apiKey = AppConfig.defaultOpenAIApiKey;
    }

    if (apiKey.isNotEmpty && apiKey != 'sk-proj-your-openai-api-key-here') {
      _openAIClient = OpenAIClient(apiKey: apiKey);
    }
  }

  /// Start listening for speech input
  Future<void> startListening({
    required Function(String) onResult,
    required Function(String) onError,
    String? healthDataContext,
  }) async {
    if (!_isInitialized || _isListening) return;

    final config = await _advancedFeatures.getFeatureConfig(
      AdvancedFeaturesService.aiSpeechFeature,
    );
    final language = config?['language'] as String? ?? 'en-US';
    final maxSeconds = config?['maxRecordingSeconds'] as int? ?? 30;

    try {
      _isListening = true;

      await _speechToText!.listen(
        onResult: (result) async {
          if (result.finalResult) {
            _isListening = false;

            // Process the speech result with AI enhancement
            final enhancedText = await _enhanceSpeechResult(
              result.recognizedWords,
              healthDataContext: healthDataContext,
            );

            onResult(enhancedText);
            await _advancedFeatures.recordFeatureUsage(
              AdvancedFeaturesService.aiSpeechFeature,
            );
          }
        },
        listenFor: Duration(seconds: maxSeconds),
        pauseFor: const Duration(seconds: 3),
        partialResults: false,
        localeId: language,
        onSoundLevelChange: null,
        cancelOnError: true,
        listenMode: stt.ListenMode.confirmation,
      );
    } catch (e) {
      _isListening = false;
      onError('Failed to start listening: $e');
    }
  }

  /// Stop listening
  Future<void> stopListening() async {
    if (_speechToText != null && _isListening) {
      await _speechToText!.stop();
      _isListening = false;
    }
  }

  /// Public method to enhance speech text using AI
  Future<String> enhanceSpeechText(
    String rawText, {
    String? healthDataContext,
  }) async {
    return await _enhanceSpeechResult(
      rawText,
      healthDataContext: healthDataContext,
    );
  }

  /// Enhance speech recognition result using AI
  Future<String> _enhanceSpeechResult(
    String rawText, {
    String? healthDataContext,
  }) async {
    if (_openAIClient == null || rawText.isEmpty) {
      return rawText;
    }

    final config = await _advancedFeatures.getFeatureConfig(
      AdvancedFeaturesService.aiSpeechFeature,
    );
    final medicalMode = config?['medicalTerminologyMode'] as bool? ?? true;
    final confidenceThreshold =
        config?['confidenceThreshold'] as double? ?? 0.8;

    try {
      final prompt = _buildEnhancementPrompt(
        rawText,
        healthDataContext,
        medicalMode,
      );

      final response = await _openAIClient!.createChatCompletion(
        request: CreateChatCompletionRequest(
          model: ChatCompletionModel.modelId('gpt-4o-mini'),
          messages: [
            ChatCompletionMessage.system(content: prompt),
            ChatCompletionMessage.user(
              content: ChatCompletionUserMessageContent.string(rawText),
            ),
          ],
          temperature: 0.1, // Low temperature for accuracy
          maxCompletionTokens: 150,
        ),
      );

      final enhancedText =
          response.choices.first.message.content?.trim() ?? rawText;

      // Validate the enhancement makes sense
      if (_isValidEnhancement(rawText, enhancedText)) {
        return enhancedText;
      } else {
        return rawText; // Fall back to original if enhancement seems wrong
      }
    } catch (e) {
      print('Error enhancing speech result: $e');
      return rawText; // Fall back to original text
    }
  }

  /// Build prompt for AI enhancement
  String _buildEnhancementPrompt(
    String rawText,
    String? context,
    bool medicalMode,
  ) {
    final basePrompt = '''
You are an AI assistant helping to improve speech-to-text accuracy for health data entry.

Your task is to:
1. Correct any obvious speech recognition errors
2. Standardize medical terminology and units
3. Extract structured health data values
4. Maintain the original meaning and intent

Rules:
- Only make corrections that are clearly needed
- Preserve numbers and measurements exactly unless obviously wrong
- Use standard medical units (kg, mmHg, mg/dL, etc.)
- Keep responses concise and focused
- If the input is unclear, return it unchanged
''';

    if (medicalMode) {
      return basePrompt +
          '''
- Focus on medical and health terminology accuracy
- Common health metrics: weight, blood pressure, heart rate, glucose, temperature
- Standard units: kg (weight), mmHg (blood pressure), bpm (heart rate), mg/dL or mmol/L (glucose)
''';
    }

    if (context != null) {
      return basePrompt + '\nContext: The user is entering data for: $context';
    }

    return basePrompt;
  }

  /// Validate that the AI enhancement is reasonable
  bool _isValidEnhancement(String original, String enhanced) {
    // Basic validation checks
    if (enhanced.length > original.length * 2)
      return false; // Too much expansion
    if (enhanced.isEmpty) return false; // Empty result

    // Check if numbers are preserved (basic check)
    final originalNumbers = RegExp(r'\d+\.?\d*').allMatches(original);
    final enhancedNumbers = RegExp(r'\d+\.?\d*').allMatches(enhanced);

    // If original had numbers, enhanced should have similar count
    if (originalNumbers.length > 0 && enhancedNumbers.length == 0) {
      return false;
    }

    return true;
  }

  /// Parse health data from speech text
  Future<Map<String, dynamic>?> parseHealthData(
    String text,
    String dataType,
  ) async {
    if (_openAIClient == null) return null;

    try {
      final prompt =
          '''
Extract structured health data from the following text for data type: $dataType

Text: "$text"

Return a JSON object with the extracted values. For example:
- Weight: {"value": 70.5, "unit": "kg"}
- Blood pressure: {"systolic": 120, "diastolic": 80, "unit": "mmHg"}
- Blood glucose: {"value": 5.5, "unit": "mmol/L"}
- Heart rate: {"value": 72, "unit": "bpm"}

If no valid data is found, return null.
Only return the JSON object, no other text.
''';

      final response = await _openAIClient!.createChatCompletion(
        request: CreateChatCompletionRequest(
          model: ChatCompletionModel.modelId('gpt-4o-mini'),
          messages: [
            ChatCompletionMessage.user(
              content: ChatCompletionUserMessageContent.string(prompt),
            ),
          ],
          temperature: 0.1,
          maxCompletionTokens: 100,
        ),
      );

      final result = response.choices.first.message.content?.trim();
      if (result != null && result.startsWith('{')) {
        return jsonDecode(result) as Map<String, dynamic>;
      }
    } catch (e) {
      print('Error parsing health data: $e');
    }

    return null;
  }

  /// Check if speech recognition is available
  bool get isAvailable => _speechToText?.isAvailable ?? false;

  /// Check if currently listening
  bool get isListening => _isListening;

  /// Get available locales for speech recognition
  Future<List<stt.LocaleName>> getAvailableLocales() async {
    if (_speechToText == null) return [];
    return await _speechToText!.locales();
  }

  /// Dispose of resources
  void dispose() {
    _speechToText?.stop();
    _speechToText = null;
    _openAIClient = null;
    _isInitialized = false;
    _isListening = false;
  }
}
