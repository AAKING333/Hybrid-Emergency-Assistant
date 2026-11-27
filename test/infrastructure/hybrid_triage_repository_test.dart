import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:rescue_agent/domain/consciousness_level.dart';
import 'package:rescue_agent/domain/manual_search.dart';
import 'package:rescue_agent/domain/network_monitor.dart';
import 'package:rescue_agent/domain/patient_vitals.dart';
import 'package:rescue_agent/domain/triage_engine.dart';
import 'package:rescue_agent/domain/triage_report.dart';
import 'package:rescue_agent/domain/triage_severity.dart';
import 'package:rescue_agent/infrastructure/hybrid_triage_repository.dart';

class FakeNetworkMonitor implements NetworkMonitor {
  FakeNetworkMonitor(this.online);

  bool online;
  final StreamController<bool> _controller = StreamController<bool>.broadcast();

  @override
  Future<bool> isOnline() async => online;

  @override
  Stream<bool> get onConnectivityChanged => _controller.stream;
}

class FakeManualSearch implements ManualSearch {
  FakeManualSearch(this.results);

  final List<String> results;
  final List<String> queries = <String>[];

  @override
  Future<List<String>> searchManuals(String query) async {
    queries.add(query);
    return results;
  }
}

class FakeTriageEngine implements TriageEngine {
  FakeTriageEngine({this.report, this.error, this.hang = false});

  final TriageReport? report;
  final Object? error;
  final bool hang;
  int calls = 0;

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
    calls++;
    if (hang) return Completer<TriageReport>().future;
    if (error != null) throw error!;
    return report!;
  }
}

void main() {
  final stableVitals = PatientVitals(
    heartRateBpm: 88,
    respiratoryRate: 18,
    systolicBp: 118,
    consciousness: ConsciousnessLevel.alert,
  );

  final onlineReport = TriageReport(
    patientId: 'online-patient',
    timestamp: DateTime.utc(2026, 11, 27, 12),
    vitals: stableVitals,
    severity: TriageSeverity.greenMinor,
    symptomDescription: 'Minor cut.',
  );

  HybridTriageRepository buildRepository({
    required FakeNetworkMonitor monitor,
    required FakeTriageEngine engine,
    required FakeManualSearch manuals,
    Duration timeout = const Duration(seconds: 5),
  }) {
    return HybridTriageRepository(
      onlineEngineFactory: () => engine,
      manualSearchFactory: () async => manuals,
      networkMonitor: monitor,
      requestTimeout: timeout,
    );
  }

  group('HybridTriageRepository routing', () {
    test('routes to Gemini when online', () async {
      final monitor = FakeNetworkMonitor(true);
      final engine = FakeTriageEngine(report: onlineReport);
      final manuals = FakeManualSearch(const <String>['Unused step.']);
      final repository = buildRepository(
        monitor: monitor,
        engine: engine,
        manuals: manuals,
      );

      final report = await repository.evaluateTriageIntake(
        vitals: stableVitals,
        symptomDescription: 'Minor cut.',
      );

      expect(report, onlineReport);
      expect(engine.calls, 1);
      expect(manuals.queries, isEmpty);
      expect(repository.lastRoute, TriageRoute.online);
    });

    test('routes directly to local rules and RAG when offline', () async {
      final monitor = FakeNetworkMonitor(false);
      final engine = FakeTriageEngine(error: StateError('must not be called'));
      final manuals = FakeManualSearch(const <String>[
        'Cool the burn under cool running water for 20 minutes.',
      ]);
      final repository = buildRepository(
        monitor: monitor,
        engine: engine,
        manuals: manuals,
      );
      final redVitals = PatientVitals(
        heartRateBpm: 120,
        respiratoryRate: 34,
        systolicBp: 90,
        consciousness: ConsciousnessLevel.alert,
      );

      final report = await repository.evaluateTriageIntake(
        vitals: redVitals,
        symptomDescription: 'Second degree burn and breathing fast.',
      );

      expect(engine.calls, 0);
      expect(report.severity, TriageSeverity.redImmediate);
      expect(report.vitals, redVitals);
      expect(report.actionSteps, manuals.results);
      expect(manuals.queries, <String>['second degree burn treatment']);
      expect(repository.lastRoute, TriageRoute.offline);
    });

    test('falls back to local triage when Gemini fails', () async {
      final monitor = FakeNetworkMonitor(true);
      final engine = FakeTriageEngine(error: StateError('api_failure'));
      final manuals = FakeManualSearch(const <String>['Local first aid step.']);
      final repository = buildRepository(
        monitor: monitor,
        engine: engine,
        manuals: manuals,
      );

      final report = await repository.evaluateTriageIntake(
        vitals: stableVitals,
        symptomDescription: 'Severe burn on hand.',
      );

      expect(engine.calls, 1);
      expect(report.actionSteps, manuals.results);
      expect(repository.lastRoute, TriageRoute.offlineFallback);
    });

    test('falls back when the online request times out', () async {
      final monitor = FakeNetworkMonitor(true);
      final engine = FakeTriageEngine(hang: true);
      final manuals = FakeManualSearch(const <String>['CPR: start compressions.']);
      final repository = buildRepository(
        monitor: monitor,
        engine: engine,
        manuals: manuals,
        timeout: const Duration(milliseconds: 20),
      );

      final report = await repository.evaluateTriageIntake(
        vitals: PatientVitals(
          heartRateBpm: 0,
          respiratoryRate: 0,
          systolicBp: 0,
          consciousness: ConsciousnessLevel.unresponsive,
        ),
        symptomDescription: 'Not breathing.',
      );

      expect(report.severity, TriageSeverity.blackDeceased);
      expect(report.actionSteps, manuals.results);
      expect(repository.lastRoute, TriageRoute.offlineFallback);
    });
  });
}
