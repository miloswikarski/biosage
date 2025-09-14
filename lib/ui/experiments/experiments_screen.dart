import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../../data/local/app_database.dart';
import '../../services/experiments_service.dart';
import '../../services/health_sync_service.dart';
import '../../services/health_service.dart';
import 'create_experiment_screen.dart';
import 'experiment_detail_screen.dart';

class ExperimentsScreen extends StatefulWidget {
  const ExperimentsScreen({super.key});

  @override
  State<ExperimentsScreen> createState() => _ExperimentsScreenState();
}

class _ExperimentsScreenState extends State<ExperimentsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late ExperimentsService _experimentsService;
  Map<String, List<Experiment>> _experimentsByStatus = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _initializeService();
    _loadExperiments();
  }

  void _initializeService() {
    final database = AppDatabase.instance;
    final healthSyncService = HealthSyncService(
      db: database,
      healthSvc: HealthService(),
    );
    _experimentsService = ExperimentsService(database, healthSyncService);
  }

  Future<void> _loadExperiments() async {
    setState(() => _isLoading = true);
    try {
      final experiments = await _experimentsService.getExperimentsByStatus();
      setState(() {
        _experimentsByStatus = experiments;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        final t = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${t.errorLoadingExperiments}: $e')),
        );
      }
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.experimentsTitle),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(
              text: l10n.experimentsActive,
              icon: const Icon(Icons.play_arrow),
            ),
            Tab(
              text: l10n.experimentsCompleted,
              icon: const Icon(Icons.check_circle),
            ),
            Tab(
              text: l10n.experimentsPaused,
              icon: const Icon(Icons.pause_circle),
            ),
            Tab(
              text: l10n.experimentsCancelled,
              icon: const Icon(Icons.cancel),
            ),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
              controller: _tabController,
              children: [
                _buildExperimentsList('active'),
                _buildExperimentsList('completed'),
                _buildExperimentsList('paused'),
                _buildExperimentsList('cancelled'),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToCreateExperiment(),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildExperimentsList(String status) {
    final experiments = _experimentsByStatus[status] ?? [];

    if (experiments.isEmpty) {
      return _buildEmptyState(status);
    }

    return RefreshIndicator(
      onRefresh: _loadExperiments,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: experiments.length,
        itemBuilder: (context, index) {
          final experiment = experiments[index];
          return _buildExperimentCard(experiment);
        },
      ),
    );
  }

  Widget _buildEmptyState(String status) {
    final l10n = AppLocalizations.of(context)!;

    String message;
    IconData icon;

    switch (status) {
      case 'active':
        message = l10n.experimentsEmptyActive;
        icon = Icons.science;
        break;
      case 'completed':
        message = l10n.experimentsEmptyCompleted;
        icon = Icons.check_circle_outline;
        break;
      case 'paused':
        message = l10n.experimentsEmptyPaused;
        icon = Icons.pause_circle_outline;
        break;
      case 'cancelled':
        message = l10n.experimentsEmptyCancelled;
        icon = Icons.cancel_outlined;
        break;
      default:
        message = l10n.experimentsEmpty;
        icon = Icons.science;
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 64, color: Theme.of(context).colorScheme.outline),
          const SizedBox(height: 16),
          Text(
            message,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(context).colorScheme.outline,
            ),
            textAlign: TextAlign.center,
          ),
          if (status == 'active') ...[
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => _navigateToCreateExperiment(),
              icon: const Icon(Icons.add),
              label: Text(l10n.experimentsCreateFirst),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildExperimentCard(Experiment experiment) {
    final l10n = AppLocalizations.of(context)!;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => _navigateToExperimentDetail(experiment.id),
        borderRadius: BorderRadius.circular(12),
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
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  _buildCategoryChip(experiment.category),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                experiment.description,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 16,
                    color: Theme.of(context).colorScheme.outline,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _formatDateRange(experiment.startDate, experiment.endDate),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  ),
                  const Spacer(),
                  if (experiment.status == 'active')
                    Text(
                      '${DateTime.now().difference(experiment.startDate).inDays} ${l10n.experimentsDays}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w500,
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

  Widget _buildCategoryChip(String category) {
    Color chipColor;
    IconData chipIcon;

    switch (category.toLowerCase()) {
      case 'supplement':
        chipColor = Colors.green;
        chipIcon = Icons.medication;
        break;
      case 'medication':
        chipColor = Colors.blue;
        chipIcon = Icons.local_pharmacy;
        break;
      case 'lifestyle':
        chipColor = Colors.orange;
        chipIcon = Icons.self_improvement;
        break;
      case 'diet':
        chipColor = Colors.purple;
        chipIcon = Icons.restaurant;
        break;
      case 'exercise':
        chipColor = Colors.red;
        chipIcon = Icons.fitness_center;
        break;
      case 'sleep':
        chipColor = Colors.indigo;
        chipIcon = Icons.bedtime;
        break;
      default:
        chipColor = Colors.grey;
        chipIcon = Icons.science;
    }

    return Chip(
      label: Text(category, style: const TextStyle(fontSize: 12)),
      avatar: Icon(chipIcon, size: 16),
      backgroundColor: chipColor.withOpacity(0.1),
      side: BorderSide(color: chipColor.withOpacity(0.3)),
    );
  }

  String _formatDateRange(DateTime startDate, DateTime? endDate) {
    final start = '${startDate.day}/${startDate.month}/${startDate.year}';
    if (endDate == null) {
      final t = AppLocalizations.of(context)!;
      return '${t.started} $start';
    }
    final end = '${endDate.day}/${endDate.month}/${endDate.year}';
    return '$start - $end';
  }

  void _navigateToCreateExperiment() async {
    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) =>
            CreateExperimentScreen(experimentsService: _experimentsService),
      ),
    );

    if (result == true) {
      _loadExperiments();
    }
  }

  void _navigateToExperimentDetail(int experimentId) async {
    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => ExperimentDetailScreen(
          experimentId: experimentId,
          experimentsService: _experimentsService,
        ),
      ),
    );

    if (result == true) {
      _loadExperiments();
    }
  }
}
