/// Application configuration constants
class AppConfig {
  // OpenAI Configuration
  // Replace this with your actual OpenAI API key for development/testing
  // In production, users should set their own API key in Settings
  static const String defaultOpenAIApiKey =
      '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';
  static const String defaultOpenAIModel = 'gpt-4o-mini';
  static const String openAIBaseUrl = 'https://api.openai.com/v1';

  // Embedding Configuration
  static const String embeddingModel = 'text-embedding-3-small';
  static const int embeddingDimensions = 1536;

  // RAG Configuration
  static const int defaultRagLimit = 5;
  static const double ragSimilarityThreshold = 0.7;

  // Health Data Configuration
  static const int defaultHealthDataDays = 7;
  static const int maxHealthDataDays = 90;

  // App Information
  static const String appName = 'BioSage';
  static const String appVersion = '1.0.0';
  static const String bundleId = 'com.grapph.biosage';

  // Development flags
  static const bool isDevelopment = true;
  static const bool enableDebugLogging = true;
  static const bool enableMockData = false;

  /// Check if the default API key has been replaced
  static bool get hasValidDefaultApiKey =>
      defaultOpenAIApiKey !=
          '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' &&
      defaultOpenAIApiKey.startsWith('sk-');

  /// Get the appropriate error message for missing API key
  static String get apiKeyErrorMessage => hasValidDefaultApiKey
      ? 'OpenAI API key not configured. Please set your API key in Settings.'
      : 'OpenAI API key not configured. Please set your API key in Settings or update the default key in AppConfig.';
}
