import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:biosage/l10n/app_localizations.dart';
import 'package:biosage/services/health_service.dart';
import 'package:biosage/data/local/app_database.dart';
import 'package:biosage/services/health_sync_service.dart';
import 'package:biosage/ui/widgets/health_status_card.dart';
import 'package:biosage/ui/widgets/health_trends_chart.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _health = HealthService();
  late final AppDatabase _db = AppDatabase();
  late final HealthSyncService _sync = HealthSyncService(
    db: _db,
    healthSvc: _health,
  );

  bool _loading = false;
  int? _steps;
  double? _hr;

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
