import 'package:flutter/material.dart';
import 'package:biosage/l10n/app_localizations.dart';
import 'package:biosage/services/reports_service.dart' as reports;
import 'package:biosage/services/ai_assistant_service.dart';
import 'package:biosage/services/document_service.dart';
import 'package:biosage/data/local/app_database.dart';
import 'package:biosage/data/vector/objectbox_store.dart';
import 'package:biosage/ui/reports/report_detail_screen.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  late AppDatabase _database;
  late ObjectBox _objectBox;
  late DocumentService _documentService;
  late AIAssistantService _aiService;
  late reports.ReportsService _reportsService;

  bool _isInitialized = false;
  bool _isGenerating = false;
  bool _isLoading = false;
  String? _initError;
  List<reports.HealthReport> _reports = [];

  @override
  void initState() {
    super.initState();
    _initializeServices();
  }

  Future<void> _initializeServices() async {
    try {
      _database = AppDatabase.instance;
      _objectBox = await ObjectBox.create();
      _documentService = DocumentService(_objectBox);
      _aiService = AIAssistantService(_database, _objectBox, _documentService);
      await _aiService.initialize();

      _reportsService = reports.ReportsService(
        database: _database,
        aiService: _aiService,
      );

      setState(() {
        _isInitialized = true;
      });

      _loadReports();
    } catch (e) {
      setState(() {
        _initError = e.toString();
      });
    }
  }

  Future<void> _loadReports() async {
    setState(() {
      _isLoading = true;
    });

    try {
      // Load saved reports from database
      final savedReports = await _reportsService.loadSavedReports();
      setState(() {
        _reports = savedReports;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _reports = [];
        _isLoading = false;
      });
    }
  }

  Future<void> _generateReport(
    reports.ReportType type,
    reports.ReportCategory category,
  ) async {
    setState(() {
      _isGenerating = true;
    });

    try {
      final report = await _reportsService.generateReport(
        type: type,
        category: category,
      );

      setState(() {
        _reports.insert(0, report);
        _isGenerating = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Report generated successfully'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      setState(() {
        _isGenerating = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error generating report: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (!_isInitialized) {
      return Scaffold(
        appBar: AppBar(title: const Text('Health Reports')),
        body: Center(
          child: _initError != null
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error, size: 64, color: Colors.red),
                    const SizedBox(height: 16),
                    Text('Initialization Error: $_initError'),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _initializeServices,
                      child: const Text('Retry'),
                    ),
                  ],
                )
              : const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 16),
                    Text('Initializing reports service...'),
                  ],
                ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Reports'),
        actions: [
          if (_isGenerating)
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            )
          else
            PopupMenuButton<String>(
              icon: const Icon(Icons.add),
              onSelected: (value) {
                final parts = value.split('_');
                final type = reports.ReportType.values.firstWhere(
                  (e) => e.name == parts[0],
                );
                final category = reports.ReportCategory.values.firstWhere(
                  (e) => e.name == parts[1],
                );
                _generateReport(type, category);
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'weekly_overall',
                  child: Text('Weekly Overall Report'),
                ),
                const PopupMenuItem(
                  value: 'monthly_fitness',
                  child: Text('Monthly Fitness Report'),
                ),
                const PopupMenuItem(
                  value: 'monthly_sleep',
                  child: Text('Monthly Sleep Report'),
                ),
                const PopupMenuItem(
                  value: 'monthly_cardiovascular',
                  child: Text('Monthly Cardiovascular Report'),
                ),
                const PopupMenuItem(
                  value: 'quarterly_overall',
                  child: Text('Quarterly Overall Report'),
                ),
                const PopupMenuItem(
                  value: 'custom_experiments',
                  child: Text('Experiments Report'),
                ),
              ],
            ),
        ],
      ),
      body: _reports.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _reports.length,
              itemBuilder: (context, index) {
                final report = _reports[index];
                return _buildReportCard(report);
              },
            ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.analytics_outlined, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'No reports generated yet',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          Text(
            'Tap the + button to generate your first health report',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => _generateReport(
              reports.ReportType.weekly,
              reports.ReportCategory.overall,
            ),
            icon: const Icon(Icons.auto_awesome),
            label: const Text('Generate Weekly Report'),
          ),
        ],
      ),
    );
  }

  Widget _buildReportCard(reports.HealthReport report) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => ReportDetailScreen(report: report),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _buildCategoryIcon(report.category),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          report.title,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${report.startDate.toLocal().toString().split(' ')[0]} - ${report.endDate.toLocal().toString().split(' ')[0]}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface.withOpacity(0.7),
                          ),
                        ),
                      ],
                    ),
                  ),
                  _buildTypeChip(report.type),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                report.summary,
                style: theme.textTheme.bodyMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.insights,
                    size: 16,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${report.keyMetrics.length} key metrics',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Generated ${_formatDate(report.generatedAt)}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryIcon(reports.ReportCategory category) {
    IconData icon;
    Color color;

    switch (category) {
      case reports.ReportCategory.overall:
        icon = Icons.dashboard;
        color = Colors.blue;
        break;
      case reports.ReportCategory.fitness:
        icon = Icons.fitness_center;
        color = Colors.orange;
        break;
      case reports.ReportCategory.sleep:
        icon = Icons.bedtime;
        color = Colors.purple;
        break;
      case reports.ReportCategory.nutrition:
        icon = Icons.restaurant;
        color = Colors.green;
        break;
      case reports.ReportCategory.cardiovascular:
        icon = Icons.favorite;
        color = Colors.red;
        break;
      case reports.ReportCategory.experiments:
        icon = Icons.science;
        color = Colors.teal;
        break;
    }

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, color: color, size: 20),
    );
  }

  Widget _buildTypeChip(reports.ReportType type) {
    return Chip(
      label: Text(
        type.name.toUpperCase(),
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
      ),
      backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
      labelStyle: TextStyle(
        color: Theme.of(context).colorScheme.onSecondaryContainer,
      ),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'today';
    } else if (difference.inDays == 1) {
      return 'yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return date.toLocal().toString().split(' ')[0];
    }
  }

  @override
  void dispose() {
    _database.close();
    super.dispose();
  }
}
