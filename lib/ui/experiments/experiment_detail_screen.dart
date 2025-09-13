import 'package:flutter/material.dart';
import '../../services/experiments_service.dart';
import '../../data/local/app_database.dart';

class ExperimentDetailScreen extends StatefulWidget {
  final int experimentId;
  final ExperimentsService experimentsService;

  const ExperimentDetailScreen({
    super.key,
    required this.experimentId,
    required this.experimentsService,
  });

  @override
  State<ExperimentDetailScreen> createState() => _ExperimentDetailScreenState();
}

class _ExperimentDetailScreenState extends State<ExperimentDetailScreen> {
  Map<String, dynamic>? _experimentStats;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadExperimentStats();
  }

  Future<void> _loadExperimentStats() async {
    setState(() => _isLoading = true);
    try {
      final stats = await widget.experimentsService.getExperimentWithStats(widget.experimentId);
      setState(() {
        _experimentStats = stats;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading experiment: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(title: const Text('Experiment Details')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_experimentStats == null || _experimentStats!.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Experiment Details')),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text('Experiment not found', style: TextStyle(fontSize: 18)),
            ],
          ),
        ),
      );
    }

    final experiment = _experimentStats!['experiment'] as Experiment;
    final totalLogs = _experimentStats!['totalLogs'] as int;
    final completedDays = _experimentStats!['completedDays'] as int;
    final complianceRate = _experimentStats!['complianceRate'] as double;
    final averageRating = _experimentStats!['averageRating'] as double?;
    final correlations = _experimentStats!['correlations'] as List<ExperimentCorrelation>;
    final daysActive = _experimentStats!['daysActive'] as int;

    return Scaffold(
      appBar: AppBar(
        title: Text(experiment.title),
        actions: [
          if (experiment.status == 'active')
            PopupMenuButton<String>(
              onSelected: (value) {
                switch (value) {
                  case 'complete':
                    _completeExperiment();
                    break;
                  case 'pause':
                    // TODO: Implement pause functionality
                    break;
                }
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'complete',
                  child: Text('Complete Experiment'),
                ),
                const PopupMenuItem(
                  value: 'pause',
                  child: Text('Pause Experiment'),
                ),
              ],
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadExperimentStats,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildExperimentHeader(experiment),
            const SizedBox(height: 24),
            _buildStatsSection(totalLogs, completedDays, complianceRate, averageRating, daysActive),
            const SizedBox(height: 24),
            if (correlations.isNotEmpty) ...[
              _buildCorrelationsSection(correlations),
              const SizedBox(height: 24),
            ],
            _buildQuickLogSection(experiment),
          ],
        ),
      ),
    );
  }

  Widget _buildExperimentHeader(Experiment experiment) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    experiment.title,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ),
                _buildStatusChip(experiment.status),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              experiment.description,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.category, size: 16, color: Theme.of(context).colorScheme.outline),
                const SizedBox(width: 4),
                Text(experiment.category.toUpperCase()),
                const SizedBox(width: 16),
                Icon(Icons.calendar_today, size: 16, color: Theme.of(context).colorScheme.outline),
                const SizedBox(width: 4),
                Text(_formatDate(experiment.startDate)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip(String status) {
    Color chipColor;
    switch (status) {
      case 'active':
        chipColor = Colors.green;
        break;
      case 'completed':
        chipColor = Colors.blue;
        break;
      case 'paused':
        chipColor = Colors.orange;
        break;
      case 'cancelled':
        chipColor = Colors.red;
        break;
      default:
        chipColor = Colors.grey;
    }

    return Chip(
      label: Text(status.toUpperCase()),
      backgroundColor: chipColor.withOpacity(0.1),
      side: BorderSide(color: chipColor.withOpacity(0.3)),
    );
  }

  Widget _buildStatsSection(int totalLogs, int completedDays, double complianceRate, double? averageRating, int daysActive) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Statistics',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildStatItem('Days Active', daysActive.toString()),
                ),
                Expanded(
                  child: _buildStatItem('Compliance', '${(complianceRate * 100).round()}%'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildStatItem('Completed Days', '$completedDays/$totalLogs'),
                ),
                Expanded(
                  child: _buildStatItem('Avg Rating', averageRating?.toStringAsFixed(1) ?? 'N/A'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.outline,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ],
    );
  }

  Widget _buildCorrelationsSection(List<ExperimentCorrelation> correlations) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Health Metric Changes',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            ...correlations.map((correlation) => _buildCorrelationItem(correlation)),
          ],
        ),
      ),
    );
  }

  Widget _buildCorrelationItem(ExperimentCorrelation correlation) {
    final percentChange = correlation.percentChange ?? 0;
    final isPositive = percentChange > 0;
    final color = isPositive ? Colors.green : Colors.red;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(correlation.metricName.replaceAll('_', ' ').toUpperCase()),
          ),
          Icon(
            isPositive ? Icons.trending_up : Icons.trending_down,
            color: color,
            size: 16,
          ),
          const SizedBox(width: 4),
          Text(
            '${percentChange.toStringAsFixed(1)}%',
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickLogSection(Experiment experiment) {
    if (experiment.status != 'active') return const SizedBox.shrink();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quick Log Today',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _logEntry(true),
                    icon: const Icon(Icons.check),
                    label: const Text('Completed'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _logEntry(false),
                    icon: const Icon(Icons.close),
                    label: const Text('Missed'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> _completeExperiment() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Complete Experiment'),
        content: const Text('Are you sure you want to complete this experiment? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Complete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        await widget.experimentsService.completeExperiment(widget.experimentId, DateTime.now());
        if (mounted) {
          Navigator.of(context).pop(true);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Experiment completed successfully!')),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error completing experiment: $e')),
          );
        }
      }
    }
  }

  Future<void> _logEntry(bool completed) async {
    try {
      await widget.experimentsService.logExperimentEntry(
        experimentId: widget.experimentId,
        date: DateTime.now(),
        completed: completed,
      );
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(completed ? 'Logged as completed!' : 'Logged as missed')),
        );
        _loadExperimentStats(); // Refresh stats
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error logging entry: $e')),
        );
      }
    }
  }
}
