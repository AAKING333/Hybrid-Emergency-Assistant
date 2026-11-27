import 'package:flutter/material.dart';

import '../../domain/triage_severity.dart';
import '../theme/app_theme.dart';

/// 24dp-radius pill showing the START priority code and severity name.
class TriageStatusBadge extends StatelessWidget {
  const TriageStatusBadge({super.key, required this.severity});

  final TriageSeverity severity;

  @override
  Widget build(BuildContext context) {
    final background = AppSeverity.color(severity);
    return Container(
      key: const Key('triage-status-badge'),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        AppSeverity.code(severity),
        style: AppTheme.mono(
          size: 14,
          color: AppSeverity.onColor(severity),
        ).copyWith(fontWeight: FontWeight.w800),
      ),
    );
  }
}
