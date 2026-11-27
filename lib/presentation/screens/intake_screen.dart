import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';

import '../../application/intake_notifier.dart';
import '../../application/triage_notifier.dart';
import '../../application/triage_state.dart';
import '../../domain/consciousness_level.dart';
import '../../domain/patient_vitals.dart';
import '../theme/app_theme.dart';
import '../widgets/metric_gauge_tile.dart';
import '../widgets/tactical_card.dart';
import '../widgets/tactical_icon_button.dart';

/// Dynamic vital intake form with 48dp controls and device-safe haptics.
class IntakeScreen extends ConsumerStatefulWidget {
  const IntakeScreen({super.key});

  @override
  ConsumerState<IntakeScreen> createState() => _IntakeScreenState();
}

class _IntakeScreenState extends ConsumerState<IntakeScreen> {
  final TextEditingController _symptomController = TextEditingController();

  static const Map<ConsciousnessLevel, String> _consciousnessLabels =
      <ConsciousnessLevel, String>{
    ConsciousnessLevel.alert: 'ALERT',
    ConsciousnessLevel.verbal: 'VERBOSE',
    ConsciousnessLevel.pain: 'PAIN',
    ConsciousnessLevel.unresponsive: 'UNRESPONSIVE',
  };

  @override
  void dispose() {
    _symptomController.dispose();
    super.dispose();
  }

  Future<void> _evaluate() async {
    HapticFeedback.lightImpact();
    final intake = ref.read(intakeNotifierProvider);
    final symptoms = intake.symptomDescription.trim();
    await ref.read(triageNotifierProvider.notifier).evaluateIntake(
          vitals: PatientVitals(
            heartRateBpm: intake.heartRate,
            respiratoryRate: intake.respiratoryRate,
            systolicBp: intake.systolicBp,
            consciousness: intake.consciousness,
          ),
          symptomDescription: symptoms.isEmpty ? null : symptoms,
          patientId: intake.patientId,
          timestamp: DateTime.now().toUtc(),
          latitude: 51.5,
          longitude: -0.125,
        );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(triageNotifierProvider);
    final intake = ref.watch(intakeNotifierProvider);
    final update = ref.read(intakeNotifierProvider.notifier);
    final busy = state is TriageAnalyzing || state is TriageToolCalling;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'TRIAGE INTAKE',
              style: AppTheme.mono(size: 22, color: AppColors.tacticalCyan),
            ),
            const SizedBox(height: AppSpacing.xs),
            const Text(
              'Capture vital signs and symptoms for START classification.',
              style: TextStyle(color: AppColors.secondaryText, fontSize: 13),
            ),
            const SizedBox(height: AppSpacing.lg),
            TacticalCard(
              child: Column(
                children: <Widget>[
                  MetricGaugeTile(
                    label: 'Heart Rate',
                    value: intake.heartRate.toDouble(),
                    unit: 'BPM',
                    min: 0,
                    max: 220,
                    step: 1,
                    statusColor: intake.heartRate > 120 ||
                            intake.heartRate <= 0
                        ? AppColors.redImmediate
                        : AppColors.cyanSoft,
                    onChanged: (value) => update.setHeartRate(value.round()),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  MetricGaugeTile(
                    label: 'Respiratory Rate',
                    value: intake.respiratoryRate.toDouble(),
                    unit: '/MIN',
                    min: 0,
                    max: 60,
                    step: 1,
                    statusColor: intake.respiratoryRate > 30 ||
                            intake.respiratoryRate <= 0
                        ? AppColors.redImmediate
                        : AppColors.cyanSoft,
                    onChanged: (value) =>
                        update.setRespiratoryRate(value.round()),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  MetricGaugeTile(
                    label: 'Systolic BP',
                    value: intake.systolicBp.toDouble(),
                    unit: 'MMHG',
                    min: 0,
                    max: 250,
                    step: 1,
                    statusColor: intake.systolicBp < 90
                        ? AppColors.yellowDelayed
                        : AppColors.cyanSoft,
                    onChanged: (value) => update.setSystolicBp(value.round()),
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
                    'CONSCIOUSNESS (AVPU)',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.secondaryText,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: _consciousnessLabels.entries.map((entry) {
                      return ConstrainedBox(
                        constraints: const BoxConstraints(
                          minWidth: 48,
                          minHeight: 48,
                          maxHeight: 48,
                        ),
                        child: ChoiceChip(
                          label: Text(entry.value),
                          selected: intake.consciousness == entry.key,
                          onSelected: (_) {
                            HapticFeedback.lightImpact();
                            update.setConsciousness(entry.key);
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            TacticalCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      TacticalIconButton(
                        icon: intake.voiceEnabled ? Icons.mic : Icons.mic_none,
                        tooltip: intake.voiceEnabled
                            ? 'Disable voice input'
                            : 'Enable voice input',
                        color: intake.voiceEnabled
                            ? AppColors.tacticalCyan
                            : AppColors.secondaryText,
                        onPressed: () => update
                            .setVoiceEnabled(!intake.voiceEnabled),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        intake.voiceEnabled
                            ? 'VOICE INPUT READY'
                            : 'VOICE INPUT OFF',
                        style: AppTheme.mono(size: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  TextField(
                    key: const Key('symptom-description'),
                    controller: _symptomController,
                    minLines: 3,
                    maxLines: 5,
                    onChanged: update.setSymptomDescription,
                    style: const TextStyle(color: AppColors.primaryText),
                    decoration: const InputDecoration(
                      labelText: 'SYMPTOM DESCRIPTION',
                      hintText: 'e.g. severe bleeding from the left arm',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            if (busy)
              Shimmer.fromColors(
                baseColor: AppColors.surfaceSlate,
                highlightColor: AppColors.slateBorder,
                child: Container(
                  height: 72,
                  margin: const EdgeInsets.only(bottom: AppSpacing.md),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceSlate,
                    borderRadius: BorderRadius.circular(AppRadius.card),
                  ),
                ),
              ),
            if (state is TriageError)
              TacticalCard(
                borderColor: AppColors.yellowDelayed,
                child: Row(
                  children: <Widget>[
                    const Icon(Icons.cloud_off_outlined,
                        color: AppColors.yellowDelayed),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        'OFFLINE / ENGINE ERROR: ${state.message}',
                        style: AppTheme.mono(
                          size: 12,
                          color: AppColors.yellowDelayed,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            if (busy)
              const Padding(
                padding: EdgeInsets.only(bottom: AppSpacing.sm),
                child: Text(
                  'ANALYZING VITALS AND TOOL OUTPUT...',
                  style: TextStyle(
                    color: AppColors.secondaryText,
                    fontSize: 12,
                    letterSpacing: 1,
                  ),
                ),
              ),
            SizedBox(
              key: const Key('evaluate-triage'),
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                onPressed: busy ? null : _evaluate,
                icon: const Icon(Icons.medical_services_outlined),
                label: const Text('EVALUATE TRIAGE'),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }
}
