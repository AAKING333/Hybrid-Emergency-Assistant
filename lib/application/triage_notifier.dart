import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/patient_vitals.dart';
import '../domain/triage_engine.dart';
import '../infrastructure/gemini_triage_service.dart';
import 'triage_state.dart';

/// The online triage engine used by default. Override in tests.
final triageEngineProvider = Provider<TriageEngine>((ref) {
  return GeminiTriageService.create();
});

final triageNotifierProvider =
    NotifierProvider<TriageNotifier, TriageState>(TriageNotifier.new);

/// Drives the intake -> analyzing -> tool calls -> result workflow.
class TriageNotifier extends Notifier<TriageState> {
  @override
  TriageState build() => const TriageState.initial();

  Future<void> evaluateIntake({
    required PatientVitals vitals,
    String? symptomDescription,
    String? patientId,
    DateTime? timestamp,
    double? latitude,
    double? longitude,
  }) async {
    state = const TriageState.analyzing();

    try {
      final report = await ref.read(triageEngineProvider).evaluateTriageIntake(
        vitals: vitals,
        symptomDescription: symptomDescription,
        patientId: patientId,
        timestamp: timestamp,
        latitude: latitude,
        longitude: longitude,
        onToolCall: (toolName) {
          state = TriageState.toolCalling(toolName);
        },
      );
      state = TriageState.completed(report);
    } catch (error) {
      state = TriageState.error(error.toString());
    }
  }

  void reset() => state = const TriageState.initial();
}
