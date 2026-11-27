import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';

import '../../application/ble_notifier.dart';
import '../../application/ble_state.dart';
import '../../application/triage_notifier.dart';
import '../../application/triage_state.dart';
import '../../domain/ble/distress_payload.dart';
import '../../domain/triage_report.dart';
import '../theme/app_theme.dart';
import '../widgets/tactical_card.dart';
import '../widgets/tactical_icon_button.dart';
import '../widgets/triage_status_badge.dart';

/// Result card with CPR cadence timing and a single-tap BLE distress broadcast.
class ResultScreen extends ConsumerStatefulWidget {
  const ResultScreen({super.key});

  @override
  ConsumerState<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends ConsumerState<ResultScreen>
    with TickerProviderStateMixin {
  late final AnimationController _cadence;
  Timer? _clock;
  int _elapsedSeconds = 0;
  bool _cadenceOn = false;

  @override
  void initState() {
    super.initState();
    _cadence = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600), // 100 BPM
    );
  }

  @override
  void dispose() {
    _clock?.cancel();
    _cadence.dispose();
    super.dispose();
  }

  void _toggleCadence() {
    HapticFeedback.lightImpact();
    setState(() {
      _cadenceOn = !_cadenceOn;
      if (_cadenceOn) {
        _elapsedSeconds = 0;
        _cadence.repeat();
        _clock = Timer.periodic(
          const Duration(seconds: 1),
          (_) => setState(() => _elapsedSeconds++),
        );
      } else {
        _cadence.stop();
        _cadence.reset();
        _clock?.cancel();
        _clock = null;
      }
    });
  }

  Future<void> _broadcast(TriageReport report) async {
    HapticFeedback.lightImpact();
    final ble = ref.read(bleMeshNotifierProvider.notifier);
    await ble.initialize();
    await ble.startScanning();
    await ble.startAdvertising(report.toDistressPayload());
  }

  @override
  Widget build(BuildContext context) {
    final report = ref.watch(completedTriageReportProvider);
    final triageState = ref.watch(triageNotifierProvider);
    final bleState = ref.watch(bleMeshNotifierProvider);
    final busy = triageState is TriageAnalyzing ||
        triageState is TriageToolCalling;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'TRIAGE RESULT',
              style: AppTheme.mono(size: 22, color: AppColors.tacticalCyan),
            ),
            const SizedBox(height: AppSpacing.xs),
            const Text(
              'Clinical classification and field actions.',
              style: TextStyle(color: AppColors.secondaryText, fontSize: 13),
            ),
            const SizedBox(height: AppSpacing.lg),
            if (busy)
              Shimmer.fromColors(
                baseColor: AppColors.surfaceSlate,
                highlightColor: AppColors.slateBorder,
                child: Container(
                  height: 184,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceSlate,
                    borderRadius: BorderRadius.circular(AppRadius.card),
                  ),
                ),
              ),
            if (report == null && !busy)
              TacticalCard(
                child: Column(
                  children: <Widget>[
                    const Icon(
                      Icons.report_off_outlined,
                      size: 40,
                      color: AppColors.secondaryText,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'NO TRIAGE RESULT YET',
                      style: AppTheme.mono(size: 14),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    const Text(
                      'Run an evaluation on the intake tab to generate a report.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.secondaryText,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            if (report != null) ...<Widget>[
              TacticalCard(
                borderColor: AppSeverity.color(report.severity),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    TriageStatusBadge(severity: report.severity),
                    const SizedBox(height: AppSpacing.md),
                    const Text(
                      'CLINICAL REASONING',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.secondaryText,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      report.symptomDescription.isEmpty
                          ? 'No symptoms recorded.'
                          : report.symptomDescription,
                      style: const TextStyle(fontSize: 14),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'PATIENT ${report.patientId}  |  ${report.timestamp.toUtc().toIso8601String()}',
                      style: AppTheme.mono(
                        size: 11,
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              TacticalCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Text(
                      'EMERGENCY ACTION STEPS',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.secondaryText,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    if (report.actionSteps == null ||
                        report.actionSteps!.isEmpty)
                      const Text(
                        'No action steps returned. Call emergency services.',
                        style: TextStyle(color: AppColors.secondaryText),
                      )
                    else
                      ...report.actionSteps!.map(
                        (step) => Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              const Icon(
                                Icons.check_circle_outline,
                                size: 20,
                                color: AppColors.cyanSoft,
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Expanded(child: Text(step)),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              TacticalCard(
                child: Row(
                  children: <Widget>[
                    AnimatedBuilder(
                      animation: _cadence,
                      builder: (context, child) {
                        final pulse = 1 + 0.18 * (_cadence.value * 2 - 1).abs();
                        return Transform.scale(
                          scale: _cadenceOn ? pulse : 1,
                          child: child,
                        );
                      },
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _cadenceOn
                              ? AppColors.tacticalCyan
                              : AppColors.slateBorder,
                        ),
                        child: const Icon(
                          Icons.monitor_heart,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          const Text(
                            'CPR CADENCE',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: AppColors.secondaryText,
                              letterSpacing: 1,
                            ),
                          ),
                          Text(
                            _cadenceOn
                                ? '100 BPM  |  ${_elapsedSeconds.toString().padLeft(3, '0')} S'
                                : '100-120 BPM  |  READY',
                            style: AppTheme.mono(size: 13),
                          ),
                        ],
                      ),
                    ),
                    TacticalIconButton(
                      icon: _cadenceOn
                          ? Icons.stop_circle_outlined
                          : Icons.play_circle_outline,
                      tooltip: _cadenceOn ? 'Stop CPR cadence' : 'Start CPR cadence',
                      onPressed: _toggleCadence,
                      color: AppColors.cyanSoft,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  key: const Key('broadcast-distress'),
                  onPressed: () => _broadcast(report),
                  icon: const Icon(Icons.bluetooth),
                  label: const Text('BROADCAST DISTRESS SIGNAL via BLE'),
                ),
              ),
              if (bleState is BleMeshError || bleState is BleMeshDisabled)
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.sm),
                  child: Row(
                    children: <Widget>[
                      const Icon(
                        Icons.cloud_off_outlined,
                        size: 18,
                        color: AppColors.yellowDelayed,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Expanded(
                        child: Text(
                          bleState is BleMeshError
                              ? bleState.message
                              : 'BLE MESH STANDBY - BROADCAST TO ACTIVATE',
                          style: AppTheme.mono(
                            size: 11,
                            color: AppColors.yellowDelayed,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: AppSpacing.lg),
            ],
          ],
        ),
      ),
    );
  }
}
