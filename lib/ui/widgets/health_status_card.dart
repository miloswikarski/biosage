import 'package:flutter/material.dart';
import 'package:biosage/l10n/app_localizations.dart';
import 'package:biosage/data/local/app_database.dart';
import 'package:intl/intl.dart';

class HealthStatusCard extends StatefulWidget {
  final AppDatabase db;

  const HealthStatusCard({super.key, required this.db});

  @override
  State<HealthStatusCard> createState() => _HealthStatusCardState();
}

class _HealthStatusCardState extends State<HealthStatusCard> {
  HealthSync? _lastSync;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadLastSync();
  }

  Future<void> _loadLastSync() async {
    try {
      final sync = await widget.db.healthDao.getLastSuccessfulSync();
      if (mounted) {
        setState(() {
          _lastSync = sync;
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

    if (_loading) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              const SizedBox(width: 12),
              Text(t.healthStatusLoading),
            ],
          ),
        ),
      );
    }

    final hasSync = _lastSync != null;
    final syncTime = hasSync ? _lastSync!.endedAt : null;
    final isRecent = hasSync && 
        syncTime != null && 
        DateTime.now().difference(syncTime).inHours < 24;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  hasSync 
                    ? (isRecent ? Icons.check_circle : Icons.schedule)
                    : Icons.sync_problem,
                  color: hasSync 
                    ? (isRecent ? Colors.green : Colors.orange)
                    : Colors.red,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  t.healthStatusTitle,
                  style: theme.textTheme.titleSmall,
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (hasSync && syncTime != null) ...[
              Text(
                '${t.healthStatusLastSync}: ${DateFormat.yMd().add_jm().format(syncTime)}',
                style: theme.textTheme.bodySmall,
              ),
              Text(
                isRecent ? t.healthStatusRecent : t.healthStatusOld,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: isRecent ? Colors.green : Colors.orange,
                ),
              ),
            ] else ...[
              Text(
                t.healthStatusNever,
                style: theme.textTheme.bodySmall?.copyWith(color: Colors.red),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
