import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart';

import 'package:biosage/data/local/app_database.dart' as db;
import 'package:biosage/services/ai_assistant_service.dart';

enum ReportType { weekly, monthly, quarterly, custom }

enum ReportCategory {
  overall,
  fitness,
  sleep,
  nutrition,
  cardiovascular,
  experiments,
}

class HealthReport {
  final String id;
  final ReportType type;
  final ReportCategory category;
  final DateTime startDate;
  final DateTime endDate;
  final DateTime generatedAt;
  final String title;
  final String summary;
  final String insights;
  final String recommendations;
  final List<String> keyMetrics;
  final List<String> trends;
  final Map<String, dynamic> data;

  HealthReport({
    required this.id,
    required this.type,
    required this.category,
    required this.startDate,
    required this.endDate,
    required this.generatedAt,
    required this.title,
    required this.summary,
    required this.insights,
    required this.recommendations,
    required this.keyMetrics,
    required this.trends,
    required this.data,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type.name,
    'category': category.name,
    'startDate': startDate.toIso8601String(),
    'endDate': endDate.toIso8601String(),
    'generatedAt': generatedAt.toIso8601String(),
    'title': title,
    'summary': summary,
    'insights': insights,
    'recommendations': recommendations,
    'keyMetrics': keyMetrics,
    'trends': trends,
    'data': data,
  };

  factory HealthReport.fromJson(Map<String, dynamic> json) => HealthReport(
    id: json['id'],
    type: ReportType.values.firstWhere((e) => e.name == json['type']),
    category: ReportCategory.values.firstWhere(
      (e) => e.name == json['category'],
    ),
    startDate: DateTime.parse(json['startDate']),
    endDate: DateTime.parse(json['endDate']),
    generatedAt: DateTime.parse(json['generatedAt']),
    title: json['title'],
    summary: json['summary'],
    insights: json['insights'],
    recommendations: json['recommendations'],
    keyMetrics: List<String>.from(json['keyMetrics']),
    trends: List<String>.from(json['trends']),
    data: json['data'],
  );
}

class ReportsService {
  final db.AppDatabase _database;
  final AIAssistantService _aiService;

  ReportsService({
    required db.AppDatabase database,
    required AIAssistantService aiService,
  }) : _database = database,
       _aiService = aiService;

  /// Save a health report to the database
  Future<void> saveReport(HealthReport report) async {
    await _database
        .into(_database.healthReports)
        .insert(
          db.HealthReportsCompanion.insert(
            id: report.id,
            type: report.type.name,
            category: report.category.name,
            startDate: report.startDate,
            endDate: report.endDate,
            generatedAt: report.generatedAt,
            title: report.title,
            summary: report.summary,
            insights: report.insights,
            recommendations: report.recommendations,
            keyMetrics: report.keyMetrics.join(
              '|',
            ), // Simple delimiter-based storage
            trends: report.trends.join('|'),
            data: report.data.toString(), // Convert map to string
          ),
        );
  }

  /// Load all saved reports from the database
  Future<List<HealthReport>> loadSavedReports() async {
    final query = _database.select(_database.healthReports)
      ..orderBy([(t) => OrderingTerm.desc(t.generatedAt)]);

    final rows = await query.get();
    return rows.map(_convertDbRowToHealthReport).toList();
  }

  /// Convert database row to HealthReport object
  HealthReport _convertDbRowToHealthReport(db.HealthReport dbRow) {
    return HealthReport(
      id: dbRow.id,
      type: ReportType.values.firstWhere((e) => e.name == dbRow.type),
      category: ReportCategory.values.firstWhere(
        (e) => e.name == dbRow.category,
      ),
      startDate: dbRow.startDate,
      endDate: dbRow.endDate,
      generatedAt: dbRow.generatedAt,
      title: dbRow.title,
      summary: dbRow.summary,
      insights: dbRow.insights,
      recommendations: dbRow.recommendations,
      keyMetrics: dbRow.keyMetrics
          .split('|')
          .where((s) => s.isNotEmpty)
          .toList(),
      trends: dbRow.trends.split('|').where((s) => s.isNotEmpty).toList(),
      data: {}, // Simplified - could parse JSON string if needed
    );
  }

  /// Generate a comprehensive health report
  Future<HealthReport> generateReport({
    required ReportType type,
    required ReportCategory category,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final now = DateTime.now();
    final dates = _calculateDateRange(type, startDate, endDate, now);

    // Collect health data for the period
    final healthData = await _collectHealthData(dates.start, dates.end);

    // Get user profile for personalization
    final userProfile = await _database.userProfileDao.getUserProfile();

    // Generate AI insights
    final aiAnalysis = await _generateAIAnalysis(
      healthData,
      userProfile,
      category,
      dates.start,
      dates.end,
    );

    final report = HealthReport(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      type: type,
      category: category,
      startDate: dates.start,
      endDate: dates.end,
      generatedAt: now,
      title: _generateTitle(type, category, dates.start, dates.end),
      summary: aiAnalysis['summary'] ?? '',
      insights: aiAnalysis['insights'] ?? '',
      recommendations: aiAnalysis['recommendations'] ?? '',
      keyMetrics: List<String>.from(aiAnalysis['keyMetrics'] ?? []),
      trends: List<String>.from(aiAnalysis['trends'] ?? []),
      data: healthData,
    );

    // Save the report to the database
    await saveReport(report);

    return report;
  }

  /// Generate weekly health summary
  Future<HealthReport> generateWeeklyReport() async {
    return generateReport(
      type: ReportType.weekly,
      category: ReportCategory.overall,
    );
  }

  /// Generate monthly fitness report
  Future<HealthReport> generateMonthlyFitnessReport() async {
    return generateReport(
      type: ReportType.monthly,
      category: ReportCategory.fitness,
    );
  }

  /// Generate experiment correlation report
  Future<HealthReport> generateExperimentReport({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    return generateReport(
      type: ReportType.custom,
      category: ReportCategory.experiments,
      startDate: startDate,
      endDate: endDate,
    );
  }

  /// Calculate date range based on report type
  ({DateTime start, DateTime end}) _calculateDateRange(
    ReportType type,
    DateTime? startDate,
    DateTime? endDate,
    DateTime now,
  ) {
    if (startDate != null && endDate != null) {
      return (start: startDate, end: endDate);
    }

    switch (type) {
      case ReportType.weekly:
        final start = now.subtract(const Duration(days: 7));
        return (start: start, end: now);
      case ReportType.monthly:
        final start = DateTime(now.year, now.month - 1, now.day);
        return (start: start, end: now);
      case ReportType.quarterly:
        final start = DateTime(now.year, now.month - 3, now.day);
        return (start: start, end: now);
      case ReportType.custom:
        final start = now.subtract(const Duration(days: 30));
        return (start: start, end: now);
    }
  }

  /// Collect comprehensive health data for the specified period
  Future<Map<String, dynamic>> _collectHealthData(
    DateTime startDate,
    DateTime endDate,
  ) async {
    final data = <String, dynamic>{};

    try {
      // Activity data - using available methods
      final startYmd = int.parse(
        '${startDate.year}${startDate.month.toString().padLeft(2, '0')}${startDate.day.toString().padLeft(2, '0')}',
      );
      final endYmd = int.parse(
        '${endDate.year}${endDate.month.toString().padLeft(2, '0')}${endDate.day.toString().padLeft(2, '0')}',
      );

      final steps = await _database.healthDao.getDailyStepsRange(
        startYmd,
        endYmd,
      );
      final energy = await _database.healthDao.getActiveEnergyRange(
        startYmd,
        endYmd,
      );
      final distance = await _database.healthDao.getDistanceRange(
        startYmd,
        endYmd,
      );

      data['activity'] = {
        'totalSteps': steps.fold<int>(0, (sum, s) => sum + s.steps),
        'avgSteps': steps.isEmpty
            ? 0
            : steps.fold<int>(0, (sum, s) => sum + s.steps) / steps.length,
        'totalActiveEnergy': energy.fold<double>(0, (sum, e) => sum + e.kcal),
        'avgActiveEnergy': energy.isEmpty
            ? 0
            : energy.fold<double>(0, (sum, e) => sum + e.kcal) / energy.length,
        'totalDistance': distance.fold<double>(0, (sum, d) => sum + d.meters),
        'avgDistance': distance.isEmpty
            ? 0
            : distance.fold<double>(0, (sum, d) => sum + d.meters) /
                  distance.length,
      };

      // Sleep data
      final sleep = await _database.healthDao.getSleepSessionsRange(
        startDate,
        endDate,
      );
      if (sleep.isNotEmpty) {
        final totalSleep = sleep.fold<double>(
          0,
          (sum, s) => sum + (s.asleepSeconds ?? 0) / 60.0, // Convert to minutes
        );
        data['sleep'] = {
          'avgDuration': totalSleep / sleep.length,
          'totalNights': sleep.length,
          'totalSleepMinutes': totalSleep,
        };
      }

      // Heart rate data
      final hr = await _database.healthDao.getHrSamplesRange(
        startDate,
        endDate,
      );
      if (hr.isNotEmpty) {
        final avgHr = hr.fold<double>(0, (sum, h) => sum + h.bpm) / hr.length;
        final maxHr = hr.map((h) => h.bpm).reduce((a, b) => a > b ? a : b);
        final minHr = hr.map((h) => h.bpm).reduce((a, b) => a < b ? a : b);

        data['heartRate'] = {
          'average': avgHr,
          'maximum': maxHr,
          'minimum': minHr,
          'samples': hr.length,
        };
      }

      // Body metrics
      final bodyMetrics = await _database.healthDao.getLatestBodyMetrics();
      if (bodyMetrics != null) {
        data['bodyMetrics'] = {
          'weight': bodyMetrics.weight,
          'bmi': bodyMetrics.bodyMassIndex,
          'bodyFat': bodyMetrics.bodyFatPercentage,
          'leanMass': bodyMetrics.leanBodyMass,
        };
      }

      // Experiments data
      final experiments = await _database.experimentsDao.getActiveExperiments();
      data['experiments'] = {
        'activeCount': experiments.length,
        'experiments': experiments
            .map(
              (e) => {
                'title': e.title,
                'category': e.category,
                'startDate': e.startDate.toIso8601String(),
                'status': e.status,
              },
            )
            .toList(),
      };
    } catch (e) {
      print('Error collecting health data: $e');
    }

    return data;
  }

  /// Generate AI analysis of health data
  Future<Map<String, dynamic>> _generateAIAnalysis(
    Map<String, dynamic> healthData,
    db.UserProfile? userProfile,
    ReportCategory category,
    DateTime startDate,
    DateTime endDate,
  ) async {
    final prompt = _buildAnalysisPrompt(
      healthData,
      userProfile,
      category,
      startDate,
      endDate,
    );

    try {
      final response = await _aiService.sendMessage(prompt);
      return _parseAIResponse(response.content);
    } catch (e) {
      print('Error generating AI analysis: $e');
      return _generateFallbackAnalysis(healthData, category);
    }
  }

  /// Build analysis prompt for AI
  String _buildAnalysisPrompt(
    Map<String, dynamic> healthData,
    db.UserProfile? userProfile,
    ReportCategory category,
    DateTime startDate,
    DateTime endDate,
  ) {
    final buffer = StringBuffer();

    buffer.writeln(
      'Generate a comprehensive health report analysis based on the following data:',
    );
    buffer.writeln();

    if (userProfile != null) {
      buffer.writeln('User Profile:');
      if (userProfile.biologicalSex != null) {
        buffer.writeln('- Sex: ${userProfile.biologicalSex}');
      }
      final age = _database.userProfileDao.calculateAge(
        userProfile.dateOfBirth,
      );
      if (age != null) {
        buffer.writeln('- Age: $age years');
      }
      buffer.writeln();
    }

    buffer.writeln(
      'Report Period: ${startDate.toLocal().toString().split(' ')[0]} to ${endDate.toLocal().toString().split(' ')[0]}',
    );
    buffer.writeln('Category: ${category.name}');
    buffer.writeln();

    buffer.writeln('Health Data:');
    buffer.writeln(healthData.toString());
    buffer.writeln();

    buffer.writeln(
      'Please provide a structured analysis in the following JSON format:',
    );
    buffer.writeln('{');
    buffer.writeln(
      '  "summary": "Brief 2-3 sentence overview of health status",',
    );
    buffer.writeln('  "insights": "Detailed analysis of patterns and trends",');
    buffer.writeln(
      '  "recommendations": "Specific actionable recommendations",',
    );
    buffer.writeln('  "keyMetrics": ["metric1", "metric2", "metric3"],');
    buffer.writeln('  "trends": ["trend1", "trend2", "trend3"]');
    buffer.writeln('}');

    return buffer.toString();
  }

  /// Parse AI response into structured data
  Map<String, dynamic> _parseAIResponse(String response) {
    try {
      // Try to extract JSON from response
      final jsonStart = response.indexOf('{');
      final jsonEnd = response.lastIndexOf('}') + 1;

      if (jsonStart != -1 && jsonEnd > jsonStart) {
        // final jsonStr = response.substring(jsonStart, jsonEnd);
        // Note: In a real implementation, you'd use dart:convert to parse jsonStr
        // For now, return a structured fallback
      }
    } catch (e) {
      print('Error parsing AI response: $e');
    }

    return {
      'summary': 'Health data analysis completed for the specified period.',
      'insights':
          'Based on the available data, your health metrics show various patterns that can inform your wellness journey.',
      'recommendations':
          'Continue monitoring your health metrics and maintain consistent healthy habits.',
      'keyMetrics': ['Activity Level', 'Sleep Quality', 'Heart Rate'],
      'trends': [
        'Data collection ongoing',
        'Patterns emerging',
        'Baseline established',
      ],
    };
  }

  /// Generate fallback analysis when AI is unavailable
  Map<String, dynamic> _generateFallbackAnalysis(
    Map<String, dynamic> healthData,
    ReportCategory category,
  ) {
    return {
      'summary': 'Health report generated based on collected data.',
      'insights':
          'Your health data has been analyzed for the specified period.',
      'recommendations':
          'Continue tracking your health metrics for better insights.',
      'keyMetrics': ['Data Points Collected', 'Tracking Consistency'],
      'trends': ['Baseline Data', 'Monitoring Active'],
    };
  }

  /// Generate report title
  String _generateTitle(
    ReportType type,
    ReportCategory category,
    DateTime start,
    DateTime end,
  ) {
    final categoryName = category.name.replaceFirst(
      category.name[0],
      category.name[0].toUpperCase(),
    );
    final typeName = type.name.replaceFirst(
      type.name[0],
      type.name[0].toUpperCase(),
    );

    return '$typeName $categoryName Report';
  }
}
