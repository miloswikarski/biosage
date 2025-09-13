import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:health/health.dart' as health;
import 'package:biosage/l10n/app_localizations.dart';

class PermissionsScreen extends StatefulWidget {
  const PermissionsScreen({super.key});

  @override
  State<PermissionsScreen> createState() => _PermissionsScreenState();
}

class _PermissionsScreenState extends State<PermissionsScreen> {
  final health.Health _health = health.Health();
  String _status = '';

  Future<void> _request() async {
    final types = <health.HealthDataType>[
      health.HealthDataType.STEPS,
      health.HealthDataType.HEART_RATE,
      health.HealthDataType.HEART_RATE_VARIABILITY_SDNN,
      health.HealthDataType.SLEEP_ASLEEP,
      health.HealthDataType.SLEEP_AWAKE,
    ];

    final permissions = types
        .map((t) => health.HealthDataAccess.READ)
        .toList(growable: false);

    bool granted = false;
    try {
      granted = await _health.requestAuthorization(
        types,
        permissions: permissions,
      );
    } catch (e) {
      if (mounted) setState(() => _status = 'Error: $e');
      return;
    }

    if (mounted) {
      setState(() {
        _status = granted ? 'granted' : 'partial-or-denied';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(t.permissionsTitle)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Platform: ${Platform.isIOS
                  ? 'iOS'
                  : Platform.isAndroid
                  ? 'Android'
                  : 'Other'}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _request,
              child: Text(t.permissionsRequest),
            ),
            const SizedBox(height: 12),
            Text(
              _status == 'granted'
                  ? t.permissionsGranted
                  : _status.isEmpty
                  ? ''
                  : t.permissionsPartial,
            ),
            const SizedBox(height: 24),
            const Text(
              'Note: Ensure Info.plist/AndroidManifest contain Health permissions. This is a skeleton only.',
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
