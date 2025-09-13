import 'package:flutter/material.dart';
import 'package:biosage/l10n/app_localizations.dart';
import 'package:biosage/data/local/app_database.dart';

class HealthTrendsChart extends StatefulWidget {
  final AppDatabase db;

  const HealthTrendsChart({super.key, required this.db});

  @override
  State<HealthTrendsChart> createState() => _HealthTrendsChartState();
}

class _HealthTrendsChartState extends State<HealthTrendsChart> {
  List<DailyStep> _stepsData = [];
  List<ActiveEnergyDailyData> _energyData = [];
  List<DistanceDailyData> _distanceData = [];
  bool _loading = true;
  int _selectedDays = 14;

  @override
  void initState() {
    super.initState();
    _loadTrends();
  }

  int _ymd(DateTime d) => d.year * 10000 + d.month * 100 + d.day;

  Future<void> _loadTrends() async {
    setState(() => _loading = true);
    try {
      final now = DateTime.now();
      final startDate = DateTime(
        now.year,
        now.month,
        now.day,
      ).subtract(Duration(days: _selectedDays - 1));
      final endDate = DateTime(now.year, now.month, now.day);

      final startYmd = _ymd(startDate);
      final endYmd = _ymd(endDate);

      final steps = await widget.db.healthDao.getDailyStepsRange(
        startYmd,
        endYmd,
      );
      final energy = await widget.db.healthDao.getActiveEnergyRange(
        startYmd,
        endYmd,
      );
      final distance = await widget.db.healthDao.getDistanceRange(
        startYmd,
        endYmd,
      );

      if (mounted) {
        setState(() {
          _stepsData = steps;
          _energyData = energy;
          _distanceData = distance;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    t.healthTrendsTitle,
                    style: theme.textTheme.titleSmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SegmentedButton<int>(
                  segments: [
                    ButtonSegment(value: 7, label: Text(t.healthTrends7d)),
                    ButtonSegment(value: 14, label: Text(t.healthTrends14d)),
                    ButtonSegment(value: 30, label: Text(t.healthTrends30d)),
                  ],
                  selected: {_selectedDays},
                  onSelectionChanged: (Set<int> selection) {
                    setState(() => _selectedDays = selection.first);
                    _loadTrends();
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (_loading) ...[
              const Center(child: CircularProgressIndicator()),
            ] else ...[
              _buildSummaryRow(t),
              const SizedBox(height: 16),
              _buildSimpleChart(t, theme),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(AppLocalizations t) {
    final totalSteps = _stepsData.fold<int>(0, (sum, d) => sum + d.steps);
    final totalEnergy = _energyData.fold<double>(0, (sum, d) => sum + d.kcal);
    final totalDistance = _distanceData.fold<double>(
      0,
      (sum, d) => sum + d.meters,
    );

    final avgSteps = _stepsData.isEmpty
        ? 0
        : (totalSteps / _stepsData.length).round();
    final avgEnergy = _energyData.isEmpty
        ? 0.0
        : totalEnergy / _energyData.length;
    final avgDistance = _distanceData.isEmpty
        ? 0.0
        : totalDistance / _distanceData.length;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildSummaryItem(
          t.healthTrendsAvgSteps,
          avgSteps.toString(),
          Icons.directions_walk,
        ),
        _buildSummaryItem(
          t.healthTrendsAvgEnergy,
          '${avgEnergy.toStringAsFixed(0)} kcal',
          Icons.local_fire_department,
        ),
        _buildSummaryItem(
          t.healthTrendsAvgDistance,
          '${(avgDistance / 1000).toStringAsFixed(1)} km',
          Icons.straighten,
        ),
      ],
    );
  }

  Widget _buildSummaryItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildSimpleChart(AppLocalizations t, ThemeData theme) {
    if (_stepsData.isEmpty) {
      return Center(
        child: Text(
          t.healthTrendsNoData,
          style: TextStyle(color: Colors.grey[600]),
        ),
      );
    }

    final maxSteps = _stepsData.fold<int>(
      0,
      (max, d) => d.steps > max ? d.steps : max,
    );
    if (maxSteps == 0) {
      return Center(
        child: Text(
          t.healthTrendsNoData,
          style: TextStyle(color: Colors.grey[600]),
        ),
      );
    }

    return SizedBox(
      height: 120,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: _stepsData.map((data) {
          final height = (data.steps / maxSteps) * 100;
          return Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 1),
              height: height,
              decoration: BoxDecoration(
                color: theme.primaryColor.withValues(alpha: 0.7),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(2),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
