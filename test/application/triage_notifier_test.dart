import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rescue_agent/application/triage_notifier.dart';
import 'package:rescue_agent/application/triage_state.dart';
import 'package:rescue_agent/domain/consciousness_level.dart';
import 'package:rescue_agent/domain/patient_vitals.dart';
import 'package:rescue_agent/domain/triage_engine.dart';
import 'package:rescue_agent/domain/triage_report.dart';
import 'package:rescue_agent/domain/triage_severity.dart';

class FakeTriageEngine implements TriageEngine {
  FakeTriageEngine({this.shouldThrow = false});

  final bool shouldThrow;
  final List<String> toolCalls = <String>[];

  @override
  Future<TriageReport> evaluateTriageIntake({
    required PatientVitals vitals,
    String? symptomDescription,
    String? patientId,
    DateTime? timestamp,
    double? latitude,
    double? longitude,
    ToolCallCallback? onToolCall,
  }) async {
    if (shouldThrow) throw StateError('gemini_unavailable');

    for (final tool in <String>['assess_vitals', 'classify_priority']) {
      toolCalls.add(tool);
      onToolCall?.call(tool);
    }

    return TriageReport(
      patientId: patientId ?? 'patient-1',
      timestamp: timestamp ?? DateTime.utc(2026, 11, 27, 12),
      vitals: vitals,
      severity: TriageSeverity.redImmediate,
      symptomDescription: symptomDescription ?? 'No radial pulse.',
      latitude: latitude,
      longitude: longitude,
      actionSteps: const <String>['Start chest compressions.'],
    );
  }
}

void main() {
  final vitals = PatientVitals(
    heartRateBpm: 0,
    respiratoryRate: 32,
    systolicBp: 70,
    consciousness: ConsciousnessLevel.unresponsive,
  );

  test('streams analyzing, tool calls and completed states', () async {
    final engine = FakeTriageEngine();
    final container = ProviderContainer(
      overrides: [triageEngineProvider.overrideWithValue(engine)],
    );
    addTearDown(container.dispose);

    final observed = <TriageState>[];
    container.listen<TriageState>(
      triageNotifierProvider,
      (previous, next) => observed.add(next),
    );

    expect(container.read(triageNotifierProvider), isA<TriageInitial>());

    await container
        .read(triageNotifierProvider.notifier)
        .evaluateIntake(vitals: vitals, symptomDescription: 'No pulse.');

    final finalState = container.read(triageNotifierProvider);
    expect(finalState, isA<TriageCompleted>());
    expect((finalState as TriageCompleted).report.severity,
        TriageSeverity.redImmediate);
    expect(engine.toolCalls, <String>['assess_vitals', 'classify_priority']);
    expect(observed.whereType<TriageAnalyzing>(), hasLength(1));
    expect(
      observed.whereType<TriageToolCalling>().map((s) => s.toolName),
      <String>['assess_vitals', 'classify_priority'],
    );
  });

  test('captures engine failures as error state', () async {
    final container = ProviderContainer(
      overrides: [
        triageEngineProvider.overrideWithValue(FakeTriageEngine(shouldThrow: true)),
      ],
    );
    addTearDown(container.dispose);

    await container
        .read(triageNotifierProvider.notifier)
        .evaluateIntake(vitals: vitals);

    final state = container.read(triageNotifierProvider);
    expect(state, isA<TriageError>());
    expect((state as TriageError).message, contains('gemini_unavailable'));

    container.read(triageNotifierProvider.notifier).reset();
    expect(container.read(triageNotifierProvider), isA<TriageInitial>());
  });
}
