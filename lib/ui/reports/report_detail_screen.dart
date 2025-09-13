import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:biosage/services/reports_service.dart';

class ReportDetailScreen extends StatefulWidget {
  final HealthReport report;

  const ReportDetailScreen({super.key, required this.report});

  @override
  State<ReportDetailScreen> createState() => _ReportDetailScreenState();
}

class _ReportDetailScreenState extends State<ReportDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.report.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: _shareReport,
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              switch (value) {
                case 'copy':
                  _copyReport();
                  break;
                case 'export':
                  _exportReport();
                  break;
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'copy',
                child: Row(
                  children: [
                    Icon(Icons.copy),
                    SizedBox(width: 8),
                    Text('Copy to Clipboard'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'export',
                child: Row(
                  children: [
                    Icon(Icons.download),
                    SizedBox(width: 8),
                    Text('Export Report'),
                  ],
                ),
              ),
            ],
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Overview', icon: Icon(Icons.dashboard)),
            Tab(text: 'Insights', icon: Icon(Icons.lightbulb)),
            Tab(text: 'Recommendations', icon: Icon(Icons.recommend)),
            Tab(text: 'Data', icon: Icon(Icons.data_usage)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildOverviewTab(),
          _buildInsightsTab(),
          _buildRecommendationsTab(),
          _buildDataTab(),
        ],
      ),
    );
  }

  Widget _buildOverviewTab() {
    final theme = Theme.of(context);
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Report header
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _buildCategoryIcon(widget.report.category),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.report.title,
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${widget.report.startDate.toLocal().toString().split(' ')[0]} - ${widget.report.endDate.toLocal().toString().split(' ')[0]}',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onSurface.withOpacity(0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                      _buildTypeChip(widget.report.type),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Generated on ${widget.report.generatedAt.toLocal().toString().split(' ')[0]}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Summary
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Summary',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  MarkdownBody(
                    data: widget.report.summary,
                    styleSheet: _buildMarkdownStyleSheet(theme),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Key Metrics
          if (widget.report.keyMetrics.isNotEmpty) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Key Metrics',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: widget.report.keyMetrics.map((metric) {
                        return Chip(
                          label: Text(metric),
                          backgroundColor: theme.colorScheme.primaryContainer,
                          labelStyle: TextStyle(
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
          
          // Trends
          if (widget.report.trends.isNotEmpty) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Trends',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...widget.report.trends.map((trend) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          children: [
                            Icon(
                              Icons.trending_up,
                              size: 16,
                              color: theme.colorScheme.primary,
                            ),
                            const SizedBox(width: 8),
                            Expanded(child: Text(trend)),
                          ],
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInsightsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Health Insights',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              MarkdownBody(
                data: widget.report.insights,
                styleSheet: _buildMarkdownStyleSheet(Theme.of(context)),
                selectable: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecommendationsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Recommendations',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              MarkdownBody(
                data: widget.report.recommendations,
                styleSheet: _buildMarkdownStyleSheet(Theme.of(context)),
                selectable: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDataTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Raw Data',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
                  ),
                ),
                child: SelectableText(
                  _formatDataForDisplay(widget.report.data),
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryIcon(ReportCategory category) {
    IconData icon;
    Color color;
    
    switch (category) {
      case ReportCategory.overall:
        icon = Icons.dashboard;
        color = Colors.blue;
        break;
      case ReportCategory.fitness:
        icon = Icons.fitness_center;
        color = Colors.orange;
        break;
      case ReportCategory.sleep:
        icon = Icons.bedtime;
        color = Colors.purple;
        break;
      case ReportCategory.nutrition:
        icon = Icons.restaurant;
        color = Colors.green;
        break;
      case ReportCategory.cardiovascular:
        icon = Icons.favorite;
        color = Colors.red;
        break;
      case ReportCategory.experiments:
        icon = Icons.science;
        color = Colors.teal;
        break;
    }
    
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }

  Widget _buildTypeChip(ReportType type) {
    return Chip(
      label: Text(
        type.name.toUpperCase(),
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
      ),
      backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
      labelStyle: TextStyle(
        color: Theme.of(context).colorScheme.onSecondaryContainer,
      ),
    );
  }

  MarkdownStyleSheet _buildMarkdownStyleSheet(ThemeData theme) {
    return MarkdownStyleSheet(
      p: TextStyle(
        color: theme.colorScheme.onSurface,
        fontSize: 14,
        height: 1.4,
      ),
      h1: TextStyle(
        color: theme.colorScheme.primary,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        height: 1.2,
      ),
      h2: TextStyle(
        color: theme.colorScheme.primary,
        fontSize: 18,
        fontWeight: FontWeight.bold,
        height: 1.2,
      ),
      h3: TextStyle(
        color: theme.colorScheme.primary,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.2,
      ),
      strong: TextStyle(
        color: theme.colorScheme.onSurface,
        fontWeight: FontWeight.bold,
      ),
      em: TextStyle(
        color: theme.colorScheme.onSurface,
        fontStyle: FontStyle.italic,
      ),
      listBullet: TextStyle(
        color: theme.colorScheme.primary,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  String _formatDataForDisplay(Map<String, dynamic> data) {
    final buffer = StringBuffer();
    
    void writeMap(Map<String, dynamic> map, int indent) {
      map.forEach((key, value) {
        final indentStr = '  ' * indent;
        if (value is Map<String, dynamic>) {
          buffer.writeln('$indentStr$key:');
          writeMap(value, indent + 1);
        } else if (value is List) {
          buffer.writeln('$indentStr$key: [${value.length} items]');
        } else {
          buffer.writeln('$indentStr$key: $value');
        }
      });
    }
    
    writeMap(data, 0);
    return buffer.toString();
  }

  void _shareReport() {
    final reportText = '''
${widget.report.title}
${widget.report.startDate.toLocal().toString().split(' ')[0]} - ${widget.report.endDate.toLocal().toString().split(' ')[0]}

SUMMARY:
${widget.report.summary}

INSIGHTS:
${widget.report.insights}

RECOMMENDATIONS:
${widget.report.recommendations}

Generated by BioSage on ${widget.report.generatedAt.toLocal().toString().split(' ')[0]}
''';

    // In a real implementation, you'd use share_plus package
    Clipboard.setData(ClipboardData(text: reportText));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Report copied to clipboard')),
    );
  }

  void _copyReport() {
    final reportText = '''
${widget.report.title}

${widget.report.summary}

${widget.report.insights}

${widget.report.recommendations}
''';

    Clipboard.setData(ClipboardData(text: reportText));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Report copied to clipboard')),
    );
  }

  void _exportReport() {
    // In a real implementation, you'd export to PDF or other formats
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Export functionality coming soon')),
    );
  }
}
