import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import '../domain/patient_vitals.dart';
import '../domain/triage_engine.dart';
import '../domain/triage_report.dart';
import '../infrastructure/connectivity_plus_monitor.dart';
import '../infrastructure/gemini_triage_service.dart';
import '../infrastructure/hybrid_triage_repository.dart';
import '../infrastructure/local_rag_service.dart';
import 'triage_state.dart';

/// Default engine: online Gemini with automatic offline rules + RAG fallback.
/// Override in tests with a fake [TriageEngine].
final triageEngineProvider = Provider<TriageEngine>((ref) {
  return HybridTriageRepository(
    onlineEngineFactory: () => GeminiTriageService.create(),
    manualSearchFactory: () async {
      final documents = await getApplicationDocumentsDirectory();
      return LocalRAGService.create(
        directory: '${documents.path}/rag',
      );
    },
    networkMonitor: ConnectivityPlusMonitor(),
  );
});

final triageNotifierProvider =
    NotifierProvider<TriageNotifier, TriageState>(TriageNotifier.new);

/// Last successful report, exposed separately so result UI can be tested
/// without driving a full triage evaluation.
final completedTriageReportProvider = Provider<TriageReport?>((ref) {
  final state = ref.watch(triageNotifierProvider);
  return switch (state) {
    TriageCompleted(:final report) => report,
    _ => null,
  };
});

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
