import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:openai_dart/openai_dart.dart';

import '../config/app_config.dart';
import '../data/vector/objectbox_store.dart';
import '../data/vector/chunk.dart';
import '../data/local/app_database.dart';
import 'document_service.dart';

/// Conversation message
class ChatMessage {
  final String id;
  final String content;
  final bool isUser;
  final DateTime timestamp;
  final List<String>? sources; // Document sources for RAG responses

  ChatMessage({
    required this.id,
    required this.content,
    required this.isUser,
    required this.timestamp,
    this.sources,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'content': _sanitizeContentForJson(content),
    'isUser': isUser,
    'timestamp': timestamp.toIso8601String(),
    'sources': sources,
  };

  /// Sanitize content to prevent JSON serialization issues
  static String _sanitizeContentForJson(String content) {
    return content
        .replaceAll('\u0000', '') // Remove null characters
        .replaceAll('\uFEFF', '') // Remove BOM
        .replaceAll('\r\n', '\n') // Normalize line endings
        .replaceAll('\r', '\n') // Normalize line endings
        .replaceAll('\\', '\\\\') // Escape backslashes
        .replaceAll('"', '\\"') // Escape quotes
        .replaceAll('\t', '\\t') // Escape tabs
        .trim();
  }

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    try {
      // Safely extract and sanitize content
      String content = json['content']?.toString() ?? '';
      content = _sanitizeContentFromJson(content);

      return ChatMessage(
        id: json['id']?.toString() ?? '',
        content: content,
        isUser: json['isUser'] == true,
        timestamp: json['timestamp'] != null
            ? DateTime.parse(json['timestamp'].toString())
            : DateTime.now(),
        sources: json['sources'] is List
            ? (json['sources'] as List).cast<String>()
            : null,
      );
    } catch (e) {
      // Return a fallback message if parsing fails
      return ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        content: 'Error loading message',
        isUser: false,
        timestamp: DateTime.now(),
      );
    }
  }

  /// Sanitize content when loading from JSON
  static String _sanitizeContentFromJson(String content) {
    return content
        .replaceAll('\\\\', '\\') // Unescape backslashes
        .replaceAll('\\"', '"') // Unescape quotes
        .replaceAll('\\t', '\t') // Unescape tabs
        .replaceAll('\u0000', '') // Remove null characters
        .replaceAll('\uFEFF', '') // Remove BOM
        .trim();
  }

  /// Sanitize AI content to prevent JSON serialization issues
  static String _sanitizeAIContent(String content) {
    return content
        .replaceAll('\u0000', '') // Remove null characters
        .replaceAll('\uFEFF', '') // Remove BOM
        .replaceAll('\r\n', '\n') // Normalize line endings
        .replaceAll('\r', '\n') // Normalize line endings
        .trim();
  }
}

/// AI Assistant service with RAG integration
class AIAssistantService {
  final ObjectBox _objectBox;
  final AppDatabase _database;
  final DocumentService _documentService;
  final FlutterSecureStorage _storage;

  // OpenAI client
  OpenAIClient? _openAIClient;

  bool _isInitialized = false;
  List<ChatMessage> _conversationHistory = [];

  AIAssistantService(
    this._database,
    this._objectBox,
    this._documentService, {
    FlutterSecureStorage? storage,
  }) : _storage = storage ?? const FlutterSecureStorage();

  /// Validate API key format
  bool _isValidApiKeyFormat(String apiKey) {
    // OpenAI API keys should start with 'sk-' and be at least 20 characters
    return apiKey.startsWith('sk-') && apiKey.length >= 20;
  }

  /// Check if API key appears to be a placeholder or default value
  bool _isPlaceholderApiKey(String apiKey) {
    // Check if it's the default placeholder key from config
    return apiKey == AppConfig.defaultOpenAIApiKey ||
        apiKey.contains('your-api-key') ||
        apiKey.contains('placeholder') ||
        apiKey.contains('example');
  }

  /// Initialize the AI service with API key and model
  Future<void> initialize() async {
    // Try to get user's API key first, fallback to default
    String? apiKey = await _storage.read(key: 'openai_api_key');

    if (apiKey == null || apiKey.isEmpty) {
      // Use default API key for development/testing
      apiKey = AppConfig.defaultOpenAIApiKey;

      // Only throw exception if default key is also not set properly
      if (!AppConfig.hasValidDefaultApiKey) {
        throw Exception(AppConfig.apiKeyErrorMessage);
      }
    }

    // Get model preference or use default
    final model =
        await _storage.read(key: 'openai_model') ??
        AppConfig.defaultOpenAIModel;

    // Validate API key format before initialization
    if (!_isValidApiKeyFormat(apiKey)) {
      throw Exception(
        'Invalid API key format. OpenAI API keys should start with "sk-" and be at least 20 characters long.',
      );
    }

    // Check if using placeholder API key
    // if (_isPlaceholderApiKey(apiKey)) {
    //   throw Exception(
    //     'Please set a valid OpenAI API key in Settings. The current key appears to be a placeholder.',
    //   );
    // }

    // Initialize OpenAI client with enhanced error handling
    try {
      _openAIClient = OpenAIClient(
        apiKey: apiKey,
        baseUrl: AppConfig.openAIBaseUrl,
      );

      print(
        'OpenAI client initialized with base URL: ${AppConfig.openAIBaseUrl}',
      );
      print('API Key format: ${apiKey.substring(0, 7)}...');
    } catch (e) {
      print('Error initializing OpenAI client: $e');
      throw Exception('Failed to initialize OpenAI client: $e');
    }

    _isInitialized = true;

    // Load conversation history
    await _loadConversationHistory();
  }

  /// Send a message and get AI response with RAG
  Future<ChatMessage> sendMessage(String userMessage) async {
    if (!_isInitialized) {
      throw Exception('AI service not initialized');
    }

    // Add user message to history
    final userMsg = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: userMessage,
      isUser: true,
      timestamp: DateTime.now(),
    );
    _conversationHistory.add(userMsg);

    try {
      // Perform RAG search for relevant context
      final ragContext = await _performRAGSearch(userMessage);

      // Get health data context if relevant
      final healthContext = await _getHealthContext(userMessage);

      // Build system prompt with context
      final systemPrompt = _buildSystemPrompt(ragContext, healthContext);

      // Prepare messages for OpenAI
      final messages = <ChatCompletionMessage>[
        ChatCompletionMessage.user(
          content: ChatCompletionUserMessageContent.string(systemPrompt),
        ),
      ];

      // Add recent conversation history
      final recentHistory = _conversationHistory.length > 10
          ? _conversationHistory.sublist(_conversationHistory.length - 10)
          : _conversationHistory;

      for (final msg in recentHistory) {
        if (msg.isUser) {
          messages.add(
            ChatCompletionMessage.user(
              content: ChatCompletionUserMessageContent.string(msg.content),
            ),
          );
        } else {
          messages.add(ChatCompletionMessage.assistant(content: msg.content));
        }
      }

      // Add current user message
      messages.add(
        ChatCompletionMessage.user(
          content: ChatCompletionUserMessageContent.string(userMessage),
        ),
      );

      // Get settings values
      final model =
          await _storage.read(key: 'openai_model') ??
          AppConfig.defaultOpenAIModel;
      final temperatureStr =
          await _storage.read(key: 'openai_temperature') ?? '0.7';
      final maxTokensStr =
          await _storage.read(key: 'openai_max_tokens') ?? '2000';

      // Parse settings with fallbacks
      double temperature = 0.7;
      int maxTokens = 2000;

      try {
        temperature = double.parse(temperatureStr);
        if (temperature < 0.0 || temperature > 2.0) temperature = 0.7;
      } catch (e) {
        temperature = 0.7;
      }

      try {
        maxTokens = int.parse(maxTokensStr);
        if (maxTokens < 1 || maxTokens > 4000) maxTokens = 2000;
      } catch (e) {
        maxTokens = 2000;
      }

      // Get AI response with enhanced error handling
      CreateChatCompletionResponse? chatCompletion;
      try {
        chatCompletion = await _openAIClient!.createChatCompletion(
          request: CreateChatCompletionRequest(
            model: ChatCompletionModel.modelId(model),
            messages: messages,
            temperature: temperature,
            maxCompletionTokens: maxTokens,
          ),
        );
      } catch (apiError) {
        print('OpenAI API Error: $apiError');
        print('Error type: ${apiError.runtimeType}');

        // Handle specific API errors with enhanced debugging
        String apiErrorMessage =
            'AI service temporarily unavailable. Please try again.';

        final errorString = apiError.toString();

        // Check for JSON decode errors (HTML response instead of JSON)
        if (errorString.contains('FormatException') &&
            errorString.contains('Failed to decode JSON')) {
          print(
            'Received HTML instead of JSON - likely API endpoint or auth issue',
          );
          print('Error details: $errorString');

          // This typically means we got an HTML error page instead of JSON
          // Most commonly caused by invalid/expired API key
          apiErrorMessage = '''
Invalid or expired OpenAI API key.

To fix this:
1. Go to Settings in the app
2. Enter a valid OpenAI API key
3. Get your API key from: https://platform.openai.com/api-keys

The current API key appears to be invalid or expired.''';
        } else if (errorString.contains('API key') ||
            errorString.contains('Unauthorized')) {
          apiErrorMessage =
              'Invalid API key. Please check your OpenAI API key in settings.';
        } else if (errorString.contains('quota') ||
            errorString.contains('billing')) {
          apiErrorMessage =
              'API quota exceeded. Please check your OpenAI account billing.';
        } else if (errorString.contains('rate limit')) {
          apiErrorMessage =
              'Too many requests. Please wait a moment and try again.';
        } else if (errorString.contains('JSON') ||
            errorString.contains('decode')) {
          apiErrorMessage = 'Response format error. Please try again.';
          // Attempt to validate and fix conversation history
          await validateAndFixConversationHistory();
        }

        // Create API error response
        final errorMsg = ChatMessage(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          content: apiErrorMessage,
          isUser: false,
          timestamp: DateTime.now(),
        );

        _conversationHistory.add(errorMsg);

        // Try to save the conversation history with the error message
        try {
          await _saveConversationHistory();
        } catch (saveError) {
          print('Failed to save conversation after API error: $saveError');
        }

        return errorMsg;
      }

      // Safely extract AI content
      String aiContent = 'No response';
      try {
        if (chatCompletion.choices.isNotEmpty &&
            chatCompletion.choices.first.message.content != null &&
            chatCompletion.choices.first.message.content!.isNotEmpty) {
          String rawContent = chatCompletion.choices.first.message.content!;

          // Sanitize the AI content to prevent JSON issues
          aiContent = ChatMessage._sanitizeAIContent(rawContent);
        }
      } catch (contentError) {
        print('Error extracting AI content: $contentError');
        aiContent = 'Error processing AI response. Please try again.';
      }

      // Extract sources from RAG context
      final sources = ragContext.isNotEmpty
          ? ragContext.map((chunk) => chunk.docId).toSet().toList()
          : null;

      // Create AI response message
      final aiMsg = ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        content: aiContent,
        isUser: false,
        timestamp: DateTime.now(),
        sources: sources,
      );

      _conversationHistory.add(aiMsg);
      await _saveConversationHistory();

      return aiMsg;
    } catch (e) {
      // Handle any other unexpected errors
      print('Unexpected error in sendMessage: $e');
      String errorMessage =
          'Sorry, I encountered an unexpected error: ${e.toString()}';

      if (e.toString().contains('JSON') || e.toString().contains('decode')) {
        errorMessage =
            'There was an issue with data formatting. Please try again or reset the conversation if the problem persists.';

        // Attempt to validate and fix conversation history
        await validateAndFixConversationHistory();
      }

      // Create error response
      final errorMsg = ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        content: errorMessage,
        isUser: false,
        timestamp: DateTime.now(),
      );

      _conversationHistory.add(errorMsg);

      // Try to save the conversation history with the error message
      try {
        await _saveConversationHistory();
      } catch (saveError) {
        print('Failed to save conversation after error: $saveError');
        // If we can't save, at least keep the conversation in memory
      }

      return errorMsg;
    }
  }

  /// Perform RAG search for relevant document context
  Future<List<RagChunk>> _performRAGSearch(String query) async {
    try {
      return await _documentService.searchDocuments(query, limit: 5);
    } catch (e) {
      return [];
    }
  }

  /// Get relevant health data context
  Future<String> _getHealthContext(String query) async {
    final lowercaseQuery = query.toLowerCase();
    final context = <String>[];

    try {
      // User profile data
      final userProfile = await _database.userProfileDao.getUserProfile();
      if (userProfile != null) {
        final profileDetails = <String>[];

        if (userProfile.biologicalSex != null) {
          profileDetails.add('Sex: ${userProfile.biologicalSex}');
        }

        final age = await _database.userProfileDao.getUserAge();
        if (age != null) {
          profileDetails.add('Age: $age years');
        }

        if (profileDetails.isNotEmpty) {
          context.add('User profile: ${profileDetails.join(', ')}');
        }
      }

      // Activity and fitness data
      if (lowercaseQuery.contains('steps') ||
          lowercaseQuery.contains('walking') ||
          lowercaseQuery.contains('activity')) {
        final recentSteps = await _database.healthDao.getDailyStepsRange(
          _getYmdDaysAgo(7),
          _getYmdToday(),
        );
        if (recentSteps.isNotEmpty) {
          final totalSteps = recentSteps.fold(0, (sum, day) => sum + day.steps);
          final avgSteps = totalSteps / recentSteps.length;
          context.add(
            'Recent 7-day step data: $totalSteps total steps, ${avgSteps.round()} average per day',
          );
        }
      }

      // Heart rate data
      if (lowercaseQuery.contains('heart') ||
          lowercaseQuery.contains('hr') ||
          lowercaseQuery.contains('pulse')) {
        final now = DateTime.now();
        final weekAgo = now.subtract(const Duration(days: 7));
        final avgHr = await _database.healthDao.getAverageHrInRange(
          weekAgo,
          now,
        );
        if (avgHr != null) {
          context.add('Recent 7-day average heart rate: ${avgHr.round()} bpm');
        }
      }

      // Sleep data
      if (lowercaseQuery.contains('sleep') || lowercaseQuery.contains('rest')) {
        final now = DateTime.now();
        final weekAgo = now.subtract(const Duration(days: 7));
        final totalSleepMinutes = await _database.healthDao
            .getTotalSleepMinutesInRange(weekAgo, now);
        if (totalSleepMinutes > 0) {
          final avgSleepHours = (totalSleepMinutes / 7) / 60;
          context.add(
            'Recent 7-day average sleep: ${avgSleepHours.toStringAsFixed(1)} hours per night',
          );
        }
      }

      // Body composition
      if (lowercaseQuery.contains('weight') ||
          lowercaseQuery.contains('body') ||
          lowercaseQuery.contains('bmi')) {
        final bodyMetrics = await _database.healthDao.getLatestBodyMetrics();
        if (bodyMetrics != null) {
          final details = <String>[];
          if (bodyMetrics.weight != null)
            details.add('Weight: ${bodyMetrics.weight!.toStringAsFixed(1)} kg');
          if (bodyMetrics.bodyMassIndex != null)
            details.add(
              'BMI: ${bodyMetrics.bodyMassIndex!.toStringAsFixed(1)}',
            );
          if (bodyMetrics.bodyFatPercentage != null)
            details.add(
              'Body fat: ${bodyMetrics.bodyFatPercentage!.toStringAsFixed(1)}%',
            );
          if (details.isNotEmpty) {
            context.add('Latest body metrics: ${details.join(', ')}');
          }
        }
      }

      // Blood pressure
      if (lowercaseQuery.contains('blood pressure') ||
          lowercaseQuery.contains('bp') ||
          lowercaseQuery.contains('hypertension')) {
        final now = DateTime.now();
        final monthAgo = now.subtract(const Duration(days: 30));
        final bpReadings = await _database.healthDao.getBloodPressureRange(
          monthAgo,
          now,
        );
        if (bpReadings.isNotEmpty) {
          final latest = bpReadings.first;
          context.add(
            'Latest blood pressure: ${latest.systolic.round()}/${latest.diastolic.round()} mmHg',
          );
        }
      }

      // Fitness metrics
      if (lowercaseQuery.contains('fitness') ||
          lowercaseQuery.contains('vo2') ||
          lowercaseQuery.contains('cardio')) {
        final fitnessMetrics = await _database.healthDao
            .getLatestFitnessMetrics();
        if (fitnessMetrics != null) {
          final details = <String>[];
          if (fitnessMetrics.vo2Max != null)
            details.add(
              'VO2 Max: ${fitnessMetrics.vo2Max!.toStringAsFixed(1)} mL/kg/min',
            );
          if (fitnessMetrics.restingHeartRate != null)
            details.add('Resting HR: ${fitnessMetrics.restingHeartRate} bpm');
          if (fitnessMetrics.walkingSpeed != null)
            details.add(
              'Walking speed: ${fitnessMetrics.walkingSpeed!.toStringAsFixed(1)} m/s',
            );
          if (details.isNotEmpty) {
            context.add('Latest fitness metrics: ${details.join(', ')}');
          }
        }
      }

      // Nutrition data
      if (lowercaseQuery.contains('nutrition') ||
          lowercaseQuery.contains('diet') ||
          lowercaseQuery.contains('water') ||
          lowercaseQuery.contains('calories')) {
        final nutritionData = await _database.healthDao.getNutritionRange(
          _getYmdDaysAgo(7),
          _getYmdToday(),
        );
        if (nutritionData.isNotEmpty) {
          final avgWater =
              nutritionData
                  .where((n) => n.waterIntake != null)
                  .map((n) => n.waterIntake!)
                  .fold(0.0, (a, b) => a + b) /
              7;
          final avgCalories =
              nutritionData
                  .where((n) => n.calories != null)
                  .map((n) => n.calories!)
                  .fold(0, (a, b) => a + b) /
              7;
          final details = <String>[];
          if (avgWater > 0)
            details.add('Water: ${avgWater.toStringAsFixed(1)} L/day');
          if (avgCalories > 0)
            details.add('Calories: ${avgCalories.round()} kcal/day');
          if (details.isNotEmpty) {
            context.add(
              'Recent 7-day nutrition averages: ${details.join(', ')}',
            );
          }
        }
      }

      // Workouts
      if (lowercaseQuery.contains('workout') ||
          lowercaseQuery.contains('exercise') ||
          lowercaseQuery.contains('training')) {
        final now = DateTime.now();
        final weekAgo = now.subtract(const Duration(days: 7));
        final workouts = await _database.healthDao.getWorkoutsRange(
          weekAgo,
          now,
        );
        if (workouts.isNotEmpty) {
          final totalMinutes = workouts.fold(
            0,
            (sum, w) => sum + w.durationMinutes,
          );
          final workoutTypes = workouts
              .map((w) => w.workoutType)
              .toSet()
              .join(', ');
          context.add(
            'Recent 7 days: ${workouts.length} workouts, $totalMinutes total minutes. Types: $workoutTypes',
          );
        }
      }
    } catch (e) {
      // Ignore health data errors but log for debugging
      context.add('Note: Some health data may not be available yet');
    }

    return context.join('\n');
  }

  /// Build system prompt with RAG and health context
  String _buildSystemPrompt(List<RagChunk> ragContext, String healthContext) {
    final prompt = StringBuffer();

    prompt.writeln(
      'You are BioSage, an AI health assistant focused on biohacking and personalized health optimization.',
    );
    prompt.writeln(
      'You help users analyze their health data, understand research, and make informed decisions.',
    );
    prompt.writeln(
      'You have access to both the user\'s personal health data and uploaded research documents.',
    );
    prompt.writeln(
      'Always prioritize evidence-based recommendations and encourage users to consult healthcare professionals for medical decisions.',
    );
    prompt.writeln();

    // Health data context
    if (healthContext.isNotEmpty) {
      prompt.writeln('=== USER\'S CURRENT HEALTH DATA ===');
      prompt.writeln(healthContext);
      prompt.writeln();
      prompt.writeln(
        'Use this health data to provide personalized insights and recommendations.',
      );
      prompt.writeln('Look for patterns, trends, and areas for optimization.');
      prompt.writeln();
    }

    // Document context from RAG
    if (ragContext.isNotEmpty) {
      prompt.writeln('=== RELEVANT RESEARCH DOCUMENTS ===');
      for (int i = 0; i < ragContext.length; i++) {
        final chunk = ragContext[i];
        prompt.writeln('Document ${i + 1} (ID: ${chunk.docId}):');
        prompt.writeln(chunk.text);
        prompt.writeln('---');
      }
      prompt.writeln();
      prompt.writeln(
        'Use these research documents to support your recommendations with scientific evidence.',
      );
      prompt.writeln(
        'Always cite the document when referencing specific information.',
      );
      prompt.writeln();
    }

    // Instructions for combining both contexts
    if (healthContext.isNotEmpty && ragContext.isNotEmpty) {
      prompt.writeln('=== INTEGRATION INSTRUCTIONS ===');
      prompt.writeln(
        'Combine the user\'s personal health data with the research evidence to provide:',
      );
      prompt.writeln('1. Personalized insights based on their current metrics');
      prompt.writeln(
        '2. Evidence-based recommendations from the research documents',
      );
      prompt.writeln(
        '3. Specific action items tailored to their health profile',
      );
      prompt.writeln(
        '4. Potential correlations between their data and research findings',
      );
      prompt.writeln();
    }

    prompt.writeln('=== RESPONSE GUIDELINES ===');
    prompt.writeln('- Be helpful, concise, and actionable');
    prompt.writeln('- Reference specific health metrics when relevant');
    prompt.writeln('- Cite document sources when using research information');
    prompt.writeln(
      '- Suggest specific experiments or interventions when appropriate',
    );
    prompt.writeln(
      '- Always recommend consulting healthcare professionals for medical concerns',
    );

    return prompt.toString();
  }

  /// Get conversation history
  List<ChatMessage> get conversationHistory =>
      List.unmodifiable(_conversationHistory);

  /// Clear conversation history
  Future<void> clearConversation() async {
    _conversationHistory.clear();
    await _saveConversationHistory();
  }

  /// Reset AI assistant state and clear all stored data
  Future<void> resetAssistant() async {
    try {
      _conversationHistory.clear();
      await _storage.delete(key: 'conversation_history');
      print('AI assistant state reset successfully');
    } catch (e) {
      print('Error resetting AI assistant: $e');
    }
  }

  /// Check if conversation history is corrupted and attempt to fix it
  Future<bool> validateAndFixConversationHistory() async {
    try {
      final historyJson = await _storage.read(key: 'conversation_history');
      if (historyJson == null || historyJson.isEmpty) {
        return true; // No history is valid
      }

      // Try to decode the JSON
      final List<dynamic> historyList = jsonDecode(historyJson);

      // Validate each message
      final validMessages = <ChatMessage>[];
      for (final json in historyList) {
        try {
          final message = ChatMessage.fromJson(json as Map<String, dynamic>);
          if (message.id.isNotEmpty && message.content.isNotEmpty) {
            validMessages.add(message);
          }
        } catch (e) {
          print('Skipping invalid message: $e');
        }
      }

      // If we have valid messages, update the stored history
      if (validMessages.isNotEmpty) {
        _conversationHistory = validMessages;
        await _saveConversationHistory();
        return true;
      } else {
        // No valid messages, clear everything
        await resetAssistant();
        return false;
      }
    } catch (e) {
      print('Conversation history is corrupted, clearing: $e');
      await resetAssistant();
      return false;
    }
  }

  /// Load conversation history from storage
  Future<void> _loadConversationHistory() async {
    try {
      final historyJson = await _storage.read(key: 'conversation_history');
      if (historyJson != null && historyJson.isNotEmpty) {
        // Validate JSON before decoding
        if (!historyJson.trim().startsWith('[') ||
            !historyJson.trim().endsWith(']')) {
          print('Invalid conversation history JSON format, clearing storage');
          await _storage.delete(key: 'conversation_history');
          _conversationHistory = [];
          return;
        }

        final List<dynamic> historyList = jsonDecode(historyJson);
        _conversationHistory = historyList
            .map((json) {
              try {
                return ChatMessage.fromJson(json as Map<String, dynamic>);
              } catch (e) {
                print('Error parsing individual message: $e');
                return null;
              }
            })
            .where((msg) => msg != null)
            .cast<ChatMessage>()
            .toList();
      }
    } catch (e) {
      print('Error loading conversation history: $e');
      // Clear corrupted data
      await _storage.delete(key: 'conversation_history');
      _conversationHistory = [];
    }
  }

  /// Save conversation history to storage
  Future<void> _saveConversationHistory() async {
    try {
      // Keep only last 50 messages to avoid storage bloat
      final historyToSave = _conversationHistory.length > 50
          ? _conversationHistory.sublist(_conversationHistory.length - 50)
          : _conversationHistory;

      // Validate messages before encoding
      final validMessages = historyToSave.where((msg) {
        return msg.id.isNotEmpty &&
            msg.content.isNotEmpty &&
            !msg.content.contains('\u0000'); // Exclude messages with null chars
      }).toList();

      if (validMessages.isEmpty) {
        // If no valid messages, just clear the storage
        await _storage.delete(key: 'conversation_history');
        return;
      }

      String historyJson;
      try {
        historyJson = jsonEncode(
          validMessages.map((msg) => msg.toJson()).toList(),
        );
      } catch (encodeError) {
        print('JSON encoding error: $encodeError');
        // Try to save individual messages and skip problematic ones
        final safeMessages = <Map<String, dynamic>>[];
        for (final msg in validMessages) {
          try {
            final msgJson = msg.toJson();
            // Test if this message can be encoded
            jsonEncode(msgJson);
            safeMessages.add(msgJson);
          } catch (msgError) {
            print('Skipping problematic message: $msgError');
          }
        }

        if (safeMessages.isEmpty) {
          await _storage.delete(key: 'conversation_history');
          return;
        }

        historyJson = jsonEncode(safeMessages);
      }

      // Validate the encoded JSON by attempting to decode it
      try {
        jsonDecode(historyJson);

        // Additional validation
        if (historyJson.isNotEmpty &&
            historyJson.startsWith('[') &&
            historyJson.endsWith(']')) {
          await _storage.write(key: 'conversation_history', value: historyJson);
        } else {
          print('Invalid JSON format generated, clearing storage');
          await _storage.delete(key: 'conversation_history');
        }
      } catch (validateError) {
        print('JSON validation failed: $validateError');
        await _storage.delete(key: 'conversation_history');
      }
    } catch (e) {
      print('Error saving conversation history: $e');
      // Try to clear corrupted data if save fails repeatedly
      try {
        await _storage.delete(key: 'conversation_history');
      } catch (_) {
        // Ignore cleanup errors
      }
    }
  }

  /// Helper to get YYYYMMDD format for days ago
  int _getYmdDaysAgo(int days) {
    final date = DateTime.now().subtract(Duration(days: days));
    return int.parse(
      '${date.year}${date.month.toString().padLeft(2, '0')}${date.day.toString().padLeft(2, '0')}',
    );
  }

  /// Helper to get today in YYYYMMDD format
  int _getYmdToday() {
    final date = DateTime.now();
    return int.parse(
      '${date.year}${date.month.toString().padLeft(2, '0')}${date.day.toString().padLeft(2, '0')}',
    );
  }

  /// Dispose resources
  void dispose() {
    // LangChain components don't need explicit disposal
  }

  // Add these public methods for testing
  @visibleForTesting
  Future<String> getHealthContextForTesting(String query) =>
      _getHealthContext(query);

  @visibleForTesting
  String buildSystemPromptForTesting(
    List<RagChunk> ragContext,
    String healthContext,
  ) => _buildSystemPrompt(ragContext, healthContext);
}
