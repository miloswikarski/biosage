import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'health_write_service.dart';
import 'advanced_features_service.dart';
import '../data/local/app_database.dart';

/// MCP Server for intelligent health data parsing and writing
/// Handles natural language input and converts it to structured HealthKit data
class HealthDataMCPServer {
  final HealthWriteService _healthWrite;
  final AdvancedFeaturesService _advancedFeatures;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  
  static const String _openAIBaseUrl = 'https://api.openai.com/v1';
  
  HealthDataMCPServer(this._healthWrite, this._advancedFeatures);

  /// Process natural language health input and write to HealthKit
  Future<HealthDataParseResult> processHealthInput(String naturalLanguageInput) async {
    try {
      // Step 1: Parse the natural language input using AI
      final parsedData = await _parseHealthDataWithAI(naturalLanguageInput);
      
      if (parsedData.isEmpty) {
        return HealthDataParseResult(
          success: false,
          message: 'Could not extract any health data from the input.',
          extractedData: [],
        );
      }

      // Step 2: Write each extracted data point to HealthKit
      final results = <HealthDataWriteResult>[];
      for (final dataPoint in parsedData) {
        final writeResult = await _writeHealthDataPoint(dataPoint);
        results.add(writeResult);
      }

      // Step 3: Generate summary response
      final successCount = results.where((r) => r.success).length;
      final totalCount = results.length;
      
      return HealthDataParseResult(
        success: successCount > 0,
        message: _generateSummaryMessage(successCount, totalCount, results),
        extractedData: results,
      );
      
    } catch (e) {
      return HealthDataParseResult(
        success: false,
        message: 'Error processing health data: $e',
        extractedData: [],
      );
    }
  }

  /// Parse natural language input using OpenAI to extract structured health data
  Future<List<HealthDataPoint>> _parseHealthDataWithAI(String input) async {
    final apiKey = await _storage.read(key: 'openai_api_key');
    if (apiKey == null || apiKey.isEmpty) {
      throw Exception('OpenAI API key not configured');
    }

    final prompt = _buildHealthDataExtractionPrompt(input);
    
    final response = await http.post(
      Uri.parse('$_openAIBaseUrl/chat/completions'),
      headers: {
        'Authorization': 'Bearer $apiKey',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'model': 'gpt-4o-mini',
        'messages': [
          {
            'role': 'system',
            'content': 'You are a health data extraction expert. Extract structured health data from natural language input and return it as JSON.',
          },
          {
            'role': 'user',
            'content': prompt,
          },
        ],
        'temperature': 0.1,
        'max_tokens': 1000,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('OpenAI API error: ${response.statusCode} - ${response.body}');
    }

    final data = jsonDecode(response.body);
    final content = data['choices'][0]['message']['content'] as String;
    
    return _parseAIResponse(content);
  }

  /// Build the prompt for health data extraction
  String _buildHealthDataExtractionPrompt(String input) {
    return '''
Extract health data from this natural language input: "$input"

Return a JSON array of health data points. Each data point should have:
- "type": one of ["weight", "blood_pressure", "blood_glucose", "hydration", "heart_rate", "steps", "calories", "sleep", "body_temperature"]
- "value": the numeric value (for blood pressure, use "systolic,diastolic" format)
- "unit": the unit of measurement
- "timestamp": ISO 8601 timestamp (use current time if not specified)
- "confidence": confidence level 0.0-1.0

Example output:
[
  {
    "type": "weight",
    "value": "75.5",
    "unit": "kg",
    "timestamp": "2024-01-15T10:30:00Z",
    "confidence": 0.95
  }
]

Only extract data you're confident about. If no health data is found, return an empty array [].
''';
  }

  /// Parse the AI response into structured health data points
  List<HealthDataPoint> _parseAIResponse(String aiResponse) {
    try {
      // Clean the response to extract JSON
      String jsonStr = aiResponse.trim();
      if (jsonStr.startsWith('```json')) {
        jsonStr = jsonStr.substring(7);
      }
      if (jsonStr.endsWith('```')) {
        jsonStr = jsonStr.substring(0, jsonStr.length - 3);
      }
      jsonStr = jsonStr.trim();

      final List<dynamic> jsonData = jsonDecode(jsonStr);
      return jsonData.map((item) => HealthDataPoint.fromJson(item)).toList();
    } catch (e) {
      print('Error parsing AI response: $e');
      return [];
    }
  }

  /// Write a single health data point to HealthKit
  Future<HealthDataWriteResult> _writeHealthDataPoint(HealthDataPoint dataPoint) async {
    try {
      final timestamp = DateTime.parse(dataPoint.timestamp);
      bool success = false;
      String message = '';

      switch (dataPoint.type) {
        case 'weight':
          final weightKg = double.parse(dataPoint.value);
          success = await _healthWrite.writeWeight(weightKg, timestamp: timestamp);
          message = success 
            ? 'Weight ${weightKg}kg recorded successfully'
            : 'Failed to record weight';
          break;

        case 'blood_pressure':
          final parts = dataPoint.value.split(',');
          if (parts.length == 2) {
            final systolic = int.parse(parts[0].trim());
            final diastolic = int.parse(parts[1].trim());
            success = await _healthWrite.writeBloodPressure(
              systolic, 
              diastolic, 
              timestamp: timestamp,
            );
            message = success 
              ? 'Blood pressure ${systolic}/${diastolic} mmHg recorded successfully'
              : 'Failed to record blood pressure';
          } else {
            message = 'Invalid blood pressure format';
          }
          break;

        case 'blood_glucose':
          final glucose = double.parse(dataPoint.value);
          success = await _healthWrite.writeBloodGlucose(glucose, timestamp: timestamp);
          message = success 
            ? 'Blood glucose ${glucose} mg/dL recorded successfully'
            : 'Failed to record blood glucose';
          break;

        case 'hydration':
          final waterLiters = double.parse(dataPoint.value);
          success = await _healthWrite.writeHydration(waterLiters, timestamp: timestamp);
          message = success 
            ? 'Hydration ${waterLiters}L recorded successfully'
            : 'Failed to record hydration';
          break;

        default:
          message = 'Health data type "${dataPoint.type}" not yet supported for writing';
      }

      return HealthDataWriteResult(
        success: success,
        message: message,
        dataType: dataPoint.type,
        value: dataPoint.value,
      );
    } catch (e) {
      return HealthDataWriteResult(
        success: false,
        message: 'Error writing ${dataPoint.type}: $e',
        dataType: dataPoint.type,
        value: dataPoint.value,
      );
    }
  }

  /// Generate a summary message for the user
  String _generateSummaryMessage(int successCount, int totalCount, List<HealthDataWriteResult> results) {
    if (successCount == 0) {
      return 'No health data could be recorded. Please check your input and try again.';
    }
    
    if (successCount == totalCount) {
      final dataTypes = results.where((r) => r.success).map((r) => r.dataType).toSet();
      return 'Successfully recorded ${dataTypes.join(', ')} data to HealthKit!';
    }
    
    return 'Recorded $successCount out of $totalCount health data points successfully.';
  }
}

/// Represents a parsed health data point
class HealthDataPoint {
  final String type;
  final String value;
  final String unit;
  final String timestamp;
  final double confidence;

  HealthDataPoint({
    required this.type,
    required this.value,
    required this.unit,
    required this.timestamp,
    required this.confidence,
  });

  factory HealthDataPoint.fromJson(Map<String, dynamic> json) {
    return HealthDataPoint(
      type: json['type'] as String,
      value: json['value'] as String,
      unit: json['unit'] as String,
      timestamp: json['timestamp'] as String,
      confidence: (json['confidence'] as num).toDouble(),
    );
  }
}

/// Result of parsing natural language health input
class HealthDataParseResult {
  final bool success;
  final String message;
  final List<HealthDataWriteResult> extractedData;

  HealthDataParseResult({
    required this.success,
    required this.message,
    required this.extractedData,
  });
}

/// Result of writing a single health data point
class HealthDataWriteResult {
  final bool success;
  final String message;
  final String dataType;
  final String value;

  HealthDataWriteResult({
    required this.success,
    required this.message,
    required this.dataType,
    required this.value,
  });
}
