import 'package:flutter/material.dart';
import 'package:biosage/l10n/app_localizations.dart';
import 'package:biosage/services/backup_service.dart';
import 'package:biosage/data/local/app_database.dart';
import 'package:biosage/data/vector/objectbox_store.dart';
import 'dart:io';

class BackupScreen extends StatefulWidget {
  const BackupScreen({super.key});

  @override
  State<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends State<BackupScreen> {
  late AppDatabase _database;
  late ObjectBox _objectBox;
  late BackupService _backupService;

  bool _isInitialized = false;
  bool _isLoading = false;
  String? _initError;
  String? _statusMessage;

  @override
  void initState() {
    super.initState();
    _initializeServices();
  }

  Future<void> _initializeServices() async {
    try {
      _database = AppDatabase.instance;
      _objectBox = await ObjectBox.create();
      _backupService = BackupService(
        database: _database,
        objectBox: _objectBox,
      );

      setState(() {
        _isInitialized = true;
      });
    } catch (e) {
      setState(() {
        _initError = e.toString();
      });
    }
  }

  Future<void> _createFullBackup() async {
    setState(() {
      _isLoading = true;
      _statusMessage = 'Creating full backup...';
    });

    try {
      final file = await _backupService.createFullBackup();
      await _backupService.shareExport(file, 'BioSage Full Backup');

      setState(() {
        _statusMessage = 'Backup created and shared successfully!';
      });
    } catch (e) {
      setState(() {
        _statusMessage = 'Error creating backup: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _exportData(ExportFormat format, BackupType type) async {
    setState(() {
      _isLoading = true;
      _statusMessage =
          'Exporting ${type.name} data as ${format.name.toUpperCase()}...';
    });

    try {
      final file = await _backupService.exportData(format: format, type: type);
      await _backupService.shareExport(
        file,
        'BioSage ${type.name} Export (${format.name.toUpperCase()})',
      );

      setState(() {
        _statusMessage = 'Export completed and shared successfully!';
      });
    } catch (e) {
      setState(() {
        _statusMessage = 'Error exporting data: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _restoreBackup() async {
    setState(() {
      _isLoading = true;
      _statusMessage = 'Selecting backup file...';
    });

    try {
      await _backupService.pickAndRestoreBackup();

      setState(() {
        _statusMessage = 'Backup restored successfully!';
      });
    } catch (e) {
      setState(() {
        _statusMessage = 'Error restoring backup: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    if (!_isInitialized) {
      return Scaffold(
        appBar: AppBar(
          title: Text(AppLocalizations.of(context)!.backupAndExport),
        ),
        body: Center(
          child: _initError != null
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error, size: 64, color: Colors.red),
                    const SizedBox(height: 16),
                    Text(
                      '${AppLocalizations.of(context)!.initializationError}: $_initError',
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _initializeServices,
                      child: Text(AppLocalizations.of(context)!.retry),
                    ),
                  ],
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(height: 16),
                    Text(
                      AppLocalizations.of(context)!.initializingBackupService,
                    ),
                  ],
                ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.backupAndExport),
        actions: [
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status message
            if (_statusMessage != null) ...[
              Card(
                color: _statusMessage!.contains('Error')
                    ? theme.colorScheme.errorContainer
                    : theme.colorScheme.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(
                        _statusMessage!.contains('Error')
                            ? Icons.error
                            : Icons.check_circle,
                        color: _statusMessage!.contains('Error')
                            ? theme.colorScheme.onErrorContainer
                            : theme.colorScheme.onPrimaryContainer,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _statusMessage!,
                          style: TextStyle(
                            color: _statusMessage!.contains('Error')
                                ? theme.colorScheme.onErrorContainer
                                : theme.colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => setState(() => _statusMessage = null),
                        icon: const Icon(Icons.close),
                        color: _statusMessage!.contains('Error')
                            ? theme.colorScheme.onErrorContainer
                            : theme.colorScheme.onPrimaryContainer,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Backup Section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.backup, color: theme.colorScheme.primary),
                        const SizedBox(width: 12),
                        Text(
                          'Backup',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Create a complete backup of all your BioSage data including health metrics, experiments, documents, and settings.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurface.withOpacity(0.7),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: _isLoading ? null : _createFullBackup,
                            icon: const Icon(Icons.backup),
                            label: const Text('Create Full Backup'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _isLoading ? null : _restoreBackup,
                            icon: const Icon(Icons.restore),
                            label: const Text('Restore Backup'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Export Section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.file_download,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Export Data',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Export specific data types in JSON or CSV format for analysis or sharing with healthcare providers.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurface.withOpacity(0.7),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Health Data Export
                    _buildExportSection(
                      'Health Data',
                      Icons.favorite,
                      Colors.red,
                      'Steps, heart rate, sleep, and other health metrics',
                      BackupType.healthData,
                    ),

                    const SizedBox(height: 12),

                    // Experiments Export
                    _buildExportSection(
                      'Experiments',
                      Icons.science,
                      Colors.teal,
                      'Health interventions, logs, and correlations',
                      BackupType.experiments,
                    ),

                    const SizedBox(height: 12),

                    // Documents Export
                    _buildExportSection(
                      'Documents',
                      Icons.description,
                      Colors.blue,
                      'Document metadata and information',
                      BackupType.documents,
                    ),

                    const SizedBox(height: 12),

                    // User Profile Export
                    _buildExportSection(
                      'User Profile',
                      Icons.person,
                      Colors.purple,
                      'Personal information and settings',
                      BackupType.userProfile,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Privacy Notice
            Card(
              color: theme.colorScheme.surfaceContainerHigh,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.privacy_tip,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Privacy Notice',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '• All data remains on your device during export\n'
                      '• Backups are created locally and shared through your chosen method\n'
                      '• No data is sent to external servers during backup/export\n'
                      '• You control where your exported data is stored and shared',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurface.withOpacity(0.8),
                      ),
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

  Widget _buildExportSection(
    String title,
    IconData icon,
    Color color,
    String description,
    BackupType type,
  ) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: theme.colorScheme.outline.withOpacity(0.2)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(icon, color: color, size: 16),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      description,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _isLoading
                      ? null
                      : () => _exportData(ExportFormat.json, type),
                  child: const Text('JSON'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  onPressed: _isLoading
                      ? null
                      : () => _exportData(ExportFormat.csv, type),
                  child: const Text('CSV'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _database.close();
    super.dispose();
  }
}
