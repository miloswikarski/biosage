import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:biosage/l10n/app_localizations.dart';
import 'package:biosage/services/health_service.dart';
import 'package:biosage/data/local/app_database.dart';
import 'package:biosage/services/health_sync_service.dart';
import 'package:biosage/services/advanced_features_service.dart';
import 'package:biosage/services/proactive_data_service.dart';
import 'package:biosage/services/health_goals_service.dart';
import 'package:biosage/ui/widgets/health_status_card.dart';
import 'package:biosage/ui/widgets/health_trends_chart.dart';
import 'package:biosage/ui/widgets/proactive_prompts_card.dart';
import 'package:biosage/ui/widgets/quick_data_entry_card.dart';
import 'package:biosage/ui/widgets/universal_health_input_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _health = HealthService();
  late final AppDatabase _db = AppDatabase.instance;
  late final HealthSyncService _sync = HealthSyncService(
    db: _db,
    healthSvc: _health,
  );
  late final AdvancedFeaturesService _advancedFeatures =
      AdvancedFeaturesService(_db);
  late final ProactiveDataService _proactiveData = ProactiveDataService(
    _db,
    _advancedFeatures,
  );
  late final HealthGoalsService _healthGoals = HealthGoalsService(
    _db,
    _advancedFeatures,
  );

  bool _loading = false;
  int? _steps;
  double? _hr;

  // Advanced features state
  bool _proactiveCollectionEnabled = false;
  bool _goalTrackingEnabled = false;
  List<DataCollectionPrompt> _activePrompts = [];
  List<HealthGoal> _activeGoals = [];

  @override
  void initState() {
    super.initState();
    _loadAdvancedFeatures();
  }

  Future<void> _loadAdvancedFeatures() async {
    try {
      // Check which advanced features are enabled
      _proactiveCollectionEnabled = await _advancedFeatures.isFeatureEnabled(
        AdvancedFeaturesService.proactiveCollectionFeature,
      );
      _goalTrackingEnabled = await _advancedFeatures.isFeatureEnabled(
        AdvancedFeaturesService.goalTrackingFeature,
      );

      // Load categories needing attention if proactive collection is enabled
      if (_proactiveCollectionEnabled) {
        final categoriesNeedingAttention = await _proactiveData
            .getCategoriesNeedingAttention();
        // For now, we'll work with categories instead of full prompt objects
        // This can be enhanced later to show more detailed prompts
      }

      // Load active goals if goal tracking is enabled
      if (_goalTrackingEnabled) {
        _activeGoals = await _healthGoals.getActiveGoals();
      }

      if (mounted) setState(() {});
    } catch (e) {
      print('Error loading advanced features: $e');
    }
  }

  Future<void> _loadMetrics() async {
    setState(() => _loading = true);
    try {
      await _health.requestReadPermissions();
      final steps = await _health.getTodaySteps();
      final hr = await _health.getTodayAvgHeartRate();
      if (!mounted) return;
      setState(() {
        _steps = steps;
        _hr = hr;
      });
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _sync7d() async {
    setState(() => _loading = true);
    try {
      await _sync.syncLastNDays(7);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.homeSyncDone)),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(t.homeTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Health Status Card
            HealthStatusCard(db: _db),
            const SizedBox(height: 16),

            // Health Trends Chart
            HealthTrendsChart(db: _db),
            const SizedBox(height: 16),

            // Advanced Features Section
            if (_proactiveCollectionEnabled || _goalTrackingEnabled) ...[
              // Proactive Data Collection Prompts
              if (_proactiveCollectionEnabled) const ProactivePromptsCard(),
              if (_proactiveCollectionEnabled) const SizedBox(height: 16),

              // AI-Powered Universal Health Data Entry
              if (_proactiveCollectionEnabled || _goalTrackingEnabled) ...[
                const UniversalHealthInputCard(),
                const SizedBox(height: 16),
              ],

              // Legacy Quick Data Entry Cards (kept as fallback)
              if (_proactiveCollectionEnabled || _goalTrackingEnabled) ...[
                ExpansionTile(
                  title: const Text('Manual Data Entry'),
                  subtitle: const Text('Traditional input fields'),
                  children: [
                    QuickDataEntryCard(
                      dataType: 'weight',
                      title: 'Weight',
                      unit: 'kg',
                      icon: Icons.monitor_weight,
                      minValue: 30,
                      maxValue: 300,
                      onValueEntered: (value, method) {
                        _loadAdvancedFeatures();
                        _loadMetrics();
                      },
                    ),
                    const SizedBox(height: 12),
                    QuickDataEntryCard(
                      dataType: 'blood_pressure',
                      title: 'Blood Pressure',
                      unit: 'mmHg',
                      icon: Icons.favorite,
                      minValue: 60,
                      maxValue: 200,
                      onValueEntered: (value, method) {
                        _loadAdvancedFeatures();
                        _loadMetrics();
                      },
                    ),
                  ],
                ),
              ],

              // Goal Progress Display
              if (_goalTrackingEnabled && _activeGoals.isNotEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.flag,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Active Goals',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ..._activeGoals
                            .take(3)
                            .map(
                              (goal) => Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            goal.title,
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodyMedium,
                                          ),
                                          Text(
                                            '${goal.category} • Target: ${goal.targetValue} ${goal.targetUnit ?? ''}',
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodySmall,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Icon(
                                      Icons.chevron_right,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurfaceVariant,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        if (_activeGoals.length > 3)
                          TextButton(
                            onPressed: () => context.push('/goals'),
                            child: Text(
                              'View all ${_activeGoals.length} goals',
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              if (_goalTrackingEnabled && _activeGoals.isNotEmpty)
                const SizedBox(height: 16),
            ],

            // Quick Actions
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.quickActions,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton(
                            onPressed: () => context.push('/permissions'),
                            child: Text(t.permissionsTitle),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => context.push('/settings'),
                            child: Text(t.settingsTitle),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Experiments button
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => context.push('/experiments'),
                        icon: const Icon(Icons.science),
                        label: Text(t.experiments),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: () => context.push('/assistant'),
                            icon: const Icon(Icons.psychology),
                            label: Text(t.aiAssistant),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => context.push('/documents'),
                            icon: const Icon(Icons.description),
                            label: Text(t.documents),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Reports button
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => context.push('/reports'),
                        icon: const Icon(Icons.analytics),
                        label: Text(t.healthReports),
                      ),
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: _loading ? null : _sync7d,
                      icon: const Icon(Icons.sync_rounded),
                      label: Text(t.homeSync7d),
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      onPressed: _loading ? null : _loadMetrics,
                      icon: const Icon(Icons.monitor_heart_outlined),
                      label: Text(t.homeLoadMetrics),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Current Metrics
            if (_steps != null || _hr != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.todaysMetrics,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 8),
                      if (_steps != null) Text('${t.homeStepsToday}: $_steps'),
                      if (_hr != null)
                        Text(
                          '${t.homeAvgHeartRate}: ${_hr!.toStringAsFixed(0)} bpm',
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
}
