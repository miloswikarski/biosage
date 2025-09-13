import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:file_picker/file_picker.dart';
import 'package:biosage/data/local/app_database.dart';
import 'package:biosage/data/vector/objectbox_store.dart';

enum ExportFormat { json, csv }

enum BackupType { full, healthData, experiments, documents, userProfile }

class BackupService {
  final AppDatabase _database;
  final ObjectBox _objectBox;

  BackupService({required AppDatabase database, required ObjectBox objectBox})
    : _database = database,
      _objectBox = objectBox;

  /// Export data in the specified format
  Future<File> exportData({
    required ExportFormat format,
    required BackupType type,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final data = await _collectDataForExport(type, startDate, endDate);

    switch (format) {
      case ExportFormat.json:
        return _exportToJson(data, type);
      case ExportFormat.csv:
        return _exportToCsv(data, type);
    }
  }

  /// Create a full backup of all user data
  Future<File> createFullBackup() async {
    final backupData = <String, dynamic>{
      'metadata': {
        'version': '1.0',
        'created': DateTime.now().toIso8601String(),
        'app': 'BioSage',
      },
      'userProfile': await _exportUserProfile(),
      'healthData': await _exportHealthData(),
      'experiments': await _exportExperiments(),
      'documents': await _exportDocuments(),
    };

    final directory = await getApplicationDocumentsDirectory();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final file = File('${directory.path}/biosage_backup_$timestamp.json');

    await file.writeAsString(
      const JsonEncoder.withIndent('  ').convert(backupData),
    );

    return file;
  }

  /// Restore data from a backup file
  Future<void> restoreFromBackup(File backupFile) async {
    try {
      final content = await backupFile.readAsString();
      final backupData = jsonDecode(content) as Map<String, dynamic>;

      // Validate backup format
      if (!_validateBackupFormat(backupData)) {
        throw Exception('Invalid backup format');
      }

      // Restore data in order
      await _restoreUserProfile(backupData['userProfile']);
      await _restoreHealthData(backupData['healthData']);
      await _restoreExperiments(backupData['experiments']);
      await _restoreDocuments(backupData['documents']);
    } catch (e) {
      throw Exception('Failed to restore backup: $e');
    }
  }

  /// Share exported data
  Future<void> shareExport(File file, String title) async {
    await Share.shareXFiles(
      [XFile(file.path)],
      text: title,
      subject: 'BioSage Data Export',
    );
  }

  /// Pick and restore from backup file
  Future<void> pickAndRestoreBackup() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
      allowMultiple: false,
    );

    if (result != null && result.files.single.path != null) {
      final file = File(result.files.single.path!);
      await restoreFromBackup(file);
    }
  }

  /// Collect data based on backup type
  Future<Map<String, dynamic>> _collectDataForExport(
    BackupType type,
    DateTime? startDate,
    DateTime? endDate,
  ) async {
    switch (type) {
      case BackupType.full:
        return {
          'userProfile': await _exportUserProfile(),
          'healthData': await _exportHealthData(startDate, endDate),
          'experiments': await _exportExperiments(),
          'documents': await _exportDocuments(),
        };
      case BackupType.healthData:
        return {'healthData': await _exportHealthData(startDate, endDate)};
      case BackupType.experiments:
        return {'experiments': await _exportExperiments()};
      case BackupType.documents:
        return {'documents': await _exportDocuments()};
      case BackupType.userProfile:
        return {'userProfile': await _exportUserProfile()};
    }
  }

  /// Export user profile data
  Future<Map<String, dynamic>?> _exportUserProfile() async {
    final profile = await _database.userProfileDao.getUserProfile();
    if (profile == null) return null;

    return {
      'firstName': profile.firstName,
      'lastName': profile.lastName,
      'biologicalSex': profile.biologicalSex,
      'dateOfBirth': profile.dateOfBirth?.toIso8601String(),
      'email': profile.email,
      'notes': profile.notes,
      'createdAt': profile.createdAt.toIso8601String(),
      'updatedAt': profile.updatedAt.toIso8601String(),
    };
  }

  /// Export health data
  Future<Map<String, dynamic>> _exportHealthData([
    DateTime? startDate,
    DateTime? endDate,
  ]) async {
    final now = DateTime.now();
    final start = startDate ?? now.subtract(const Duration(days: 365));
    final end = endDate ?? now;

    final startYmd = int.parse(
      '${start.year}${start.month.toString().padLeft(2, '0')}${start.day.toString().padLeft(2, '0')}',
    );
    final endYmd = int.parse(
      '${end.year}${end.month.toString().padLeft(2, '0')}${end.day.toString().padLeft(2, '0')}',
    );

    return {
      'dateRange': {
        'start': start.toIso8601String(),
        'end': end.toIso8601String(),
      },
      'steps': (await _database.healthDao.getDailyStepsRange(startYmd, endYmd))
          .map((s) => {'date': s.ymd, 'steps': s.steps, 'source': s.source})
          .toList(),
      'activeEnergy':
          (await _database.healthDao.getActiveEnergyRange(startYmd, endYmd))
              .map((e) => {'date': e.ymd, 'kcal': e.kcal, 'source': e.source})
              .toList(),
      'distance': (await _database.healthDao.getDistanceRange(startYmd, endYmd))
          .map((d) => {'date': d.ymd, 'meters': d.meters, 'source': d.source})
          .toList(),
      'heartRate': (await _database.healthDao.getHrSamplesRange(start, end))
          .map(
            (hr) => {
              'timestamp': hr.ts.toIso8601String(),
              'bpm': hr.bpm,
              'source': hr.source,
            },
          )
          .toList(),
      'sleep': (await _database.healthDao.getSleepSessionsRange(start, end))
          .map(
            (s) => {
              'start': s.start.toIso8601String(),
              'end': s.end.toIso8601String(),
              'asleepSeconds': s.asleepSeconds,
              'stage': s.stage,
            },
          )
          .toList(),
    };
  }

  /// Export experiments data
  Future<Map<String, dynamic>> _exportExperiments() async {
    final experiments = await _database.experimentsDao.getAllExperiments();

    final experimentsData = <Map<String, dynamic>>[];

    for (final experiment in experiments) {
      // Get logs for the last year
      final now = DateTime.now();
      final oneYearAgo = now.subtract(const Duration(days: 365));
      final startYmd = int.parse(
        '${oneYearAgo.year}${oneYearAgo.month.toString().padLeft(2, '0')}${oneYearAgo.day.toString().padLeft(2, '0')}',
      );
      final endYmd = int.parse(
        '${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}',
      );

      final logs = await _database.experimentsDao.getExperimentLogs(
        experiment.id,
        startYmd,
        endYmd,
      );
      final correlations = await _database.experimentsDao
          .getExperimentCorrelations(experiment.id);

      experimentsData.add({
        'id': experiment.id,
        'title': experiment.title,
        'description': experiment.description,
        'category': experiment.category,
        'startDate': experiment.startDate.toIso8601String(),
        'endDate': experiment.endDate?.toIso8601String(),
        'status': experiment.status,
        'parameters': experiment.parameters,
        'trackedMetrics': experiment.trackedMetrics,
        'notes': experiment.notes,
        'createdAt': experiment.createdAt.toIso8601String(),
        'updatedAt': experiment.updatedAt.toIso8601String(),
        'logs': logs
            .map(
              (log) => {
                'date': log.ymd,
                'completed': log.completed,
                'dosage': log.dosage,
                'timeOfDay': log.timeOfDay,
                'notes': log.notes,
                'sideEffects': log.sideEffects,
                'rating': log.rating,
                'createdAt': log.createdAt.toIso8601String(),
              },
            )
            .toList(),
        'correlations': correlations
            .map(
              (corr) => {
                'metricName': corr.metricName,
                'baselineValue': corr.baselineValue,
                'currentValue': corr.currentValue,
                'percentChange': corr.percentChange,
                'pValue': corr.pValue,
                'dataPoints': corr.dataPoints,
                'lastCalculated': corr.lastCalculated.toIso8601String(),
              },
            )
            .toList(),
      });
    }

    return {'experiments': experimentsData};
  }

  /// Export documents data (metadata only, not file content)
  Future<Map<String, dynamic>> _exportDocuments() async {
    // Note: This exports document metadata only
    // File content would need separate handling for full backup
    final documents = _objectBox.documents.getAll();

    return {
      'documents': documents
          .map(
            (doc) => {
              'id': doc.id,
              'title': doc.title,
              'filePath': doc.filePath,
              'mimeType': doc.mimeType,
              'fileSizeBytes': doc.fileSizeBytes,
              'uploadedAt': doc.uploadedAt.toIso8601String(),
              'processedAt': doc.processedAt?.toIso8601String(),
              'chunkCount': doc.chunkCount,
              'isProcessed': doc.isProcessed,
            },
          )
          .toList(),
    };
  }

  /// Export data to JSON format
  Future<File> _exportToJson(Map<String, dynamic> data, BackupType type) async {
    final directory = await getApplicationDocumentsDirectory();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final filename = 'biosage_${type.name}_$timestamp.json';
    final file = File('${directory.path}/$filename');

    await file.writeAsString(const JsonEncoder.withIndent('  ').convert(data));

    return file;
  }

  /// Export data to CSV format
  Future<File> _exportToCsv(Map<String, dynamic> data, BackupType type) async {
    final directory = await getApplicationDocumentsDirectory();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final filename = 'biosage_${type.name}_$timestamp.csv';
    final file = File('${directory.path}/$filename');

    final csvContent = _convertToCsv(data, type);
    await file.writeAsString(csvContent);

    return file;
  }

  /// Convert data to CSV format
  String _convertToCsv(Map<String, dynamic> data, BackupType type) {
    final buffer = StringBuffer();

    switch (type) {
      case BackupType.healthData:
        _convertHealthDataToCsv(data['healthData'], buffer);
        break;
      case BackupType.experiments:
        _convertExperimentsToCsv(data['experiments'], buffer);
        break;
      default:
        // For complex data types, fall back to JSON-like representation
        buffer.writeln('Type,Data');
        buffer.writeln('${type.name},"${jsonEncode(data)}"');
    }

    return buffer.toString();
  }

  /// Convert health data to CSV
  void _convertHealthDataToCsv(
    Map<String, dynamic> healthData,
    StringBuffer buffer,
  ) {
    // Steps data
    if (healthData['steps'] != null) {
      buffer.writeln('Steps Data');
      buffer.writeln('Date,Steps,Source');
      for (final step in healthData['steps']) {
        buffer.writeln(
          '${step['date']},${step['steps']},${step['source'] ?? ''}',
        );
      }
      buffer.writeln();
    }

    // Heart rate data
    if (healthData['heartRate'] != null) {
      buffer.writeln('Heart Rate Data');
      buffer.writeln('Timestamp,BPM,Source');
      for (final hr in healthData['heartRate']) {
        buffer.writeln('${hr['timestamp']},${hr['bpm']},${hr['source'] ?? ''}');
      }
      buffer.writeln();
    }
  }

  /// Convert experiments to CSV
  void _convertExperimentsToCsv(
    Map<String, dynamic> experimentsData,
    StringBuffer buffer,
  ) {
    buffer.writeln('Experiments Data');
    buffer.writeln('ID,Title,Category,Status,Start Date,End Date,Description');

    for (final exp in experimentsData['experiments']) {
      buffer.writeln(
        '${exp['id']},${exp['title']},${exp['category']},${exp['status']},${exp['startDate']},${exp['endDate'] ?? ''},${exp['description']}',
      );
    }
  }

  /// Validate backup format
  bool _validateBackupFormat(Map<String, dynamic> backupData) {
    return backupData.containsKey('metadata') &&
        backupData['metadata']['app'] == 'BioSage';
  }

  /// Restore user profile
  Future<void> _restoreUserProfile(Map<String, dynamic>? profileData) async {
    if (profileData == null) return;

    await _database.userProfileDao.upsertUserProfile(
      firstName: profileData['firstName'],
      lastName: profileData['lastName'],
      biologicalSex: profileData['biologicalSex'],
      dateOfBirth: profileData['dateOfBirth'] != null
          ? DateTime.parse(profileData['dateOfBirth'])
          : null,
      email: profileData['email'],
      notes: profileData['notes'],
    );
  }

  /// Restore health data (placeholder - would need detailed implementation)
  Future<void> _restoreHealthData(Map<String, dynamic>? healthData) async {
    if (healthData == null) return;
    // Implementation would restore health data to database
    // This is a complex operation that would need careful handling
  }

  /// Restore experiments (placeholder - would need detailed implementation)
  Future<void> _restoreExperiments(
    Map<String, dynamic>? experimentsData,
  ) async {
    if (experimentsData == null) return;
    // Implementation would restore experiments to database
  }

  /// Restore documents (placeholder - would need detailed implementation)
  Future<void> _restoreDocuments(Map<String, dynamic>? documentsData) async {
    if (documentsData == null) return;
    // Implementation would restore document metadata
    // File content restoration would need separate handling
  }
}
