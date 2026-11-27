import 'dart:async';

import 'package:uuid/uuid.dart';

import '../domain/manual_search.dart';
import '../domain/network_monitor.dart';
import '../domain/patient_vitals.dart';
import '../domain/triage_engine.dart';
import '../domain/triage_report.dart';
import '../domain/triage_rules.dart';
import '../domain/triage_severity.dart';

typedef TriageEngineFactory = TriageEngine Function();
typedef ManualSearchFactory = Future<ManualSearch> Function();

enum TriageRoute { online, offlineFallback, offline }

/// Routes triage requests to Gemini when connected and to local rules + RAG
/// when the network is unavailable or the online engine fails.
class HybridTriageRepository implements TriageEngine {
  HybridTriageRepository({
    required TriageEngineFactory onlineEngineFactory,
    required ManualSearchFactory manualSearchFactory,
    required NetworkMonitor networkMonitor,
    this.requestTimeout = const Duration(seconds: 8),
  }) : _onlineEngineFactory = onlineEngineFactory,
       _manualSearchFactory = manualSearchFactory,
       _networkMonitor = networkMonitor;

  final TriageEngineFactory _onlineEngineFactory;
  final ManualSearchFactory _manualSearchFactory;
  final NetworkMonitor _networkMonitor;
  final Duration requestTimeout;

  Future<ManualSearch>? _cachedManualSearch;
  TriageRoute? _lastRoute;

  TriageRoute? get lastRoute => _lastRoute;

  Future<bool> isOnline() => _networkMonitor.isOnline();

  Stream<bool> get onConnectivityChanged =>
      _networkMonitor.onConnectivityChanged;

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
    final online = await _networkMonitor.isOnline();

    if (online) {
      try {
        final report = await _onlineEngineFactory()
            .evaluateTriageIntake(
              vitals: vitals,
              symptomDescription: symptomDescription,
              patientId: patientId,
              timestamp: timestamp,
              latitude: latitude,
              longitude: longitude,
              onToolCall: onToolCall,
            )
            .timeout(requestTimeout);
        _lastRoute = TriageRoute.online;
        return report;
      } catch (_) {
        return _evaluateOffline(
          vitals: vitals,
          symptomDescription: symptomDescription,
          patientId: patientId,
          timestamp: timestamp,
          latitude: latitude,
          longitude: longitude,
          onToolCall: onToolCall,
          route: TriageRoute.offlineFallback,
        );
      }
    }

    return _evaluateOffline(
      vitals: vitals,
      symptomDescription: symptomDescription,
      patientId: patientId,
      timestamp: timestamp,
      latitude: latitude,
      longitude: longitude,
      onToolCall: onToolCall,
      route: TriageRoute.offline,
    );
  }

  Future<TriageReport> _evaluateOffline({
    required PatientVitals vitals,
    String? symptomDescription,
    String? patientId,
    DateTime? timestamp,
    double? latitude,
    double? longitude,
    ToolCallCallback? onToolCall,
    required TriageRoute route,
  }) async {
    _lastRoute = route;
    onToolCall?.call('local_rules');

    final symptoms = symptomDescription ?? '';
    final proposed = _proposeSeverity(vitals, symptoms);
    final severity = proposed == TriageSeverity.blackDeceased
        ? proposed
        : TriageRules.enforce(vitals: vitals, proposed: proposed);

    final manualSearch = await (_cachedManualSearch ??=
        _manualSearchFactory());
    onToolCall?.call('local_manual_search');
    final steps = await manualSearch.searchManuals(_buildQuery(symptoms, severity));

    return TriageReport(
      patientId: patientId ?? const Uuid().v4(),
      timestamp: timestamp ?? DateTime.now().toUtc(),
      vitals: vitals,
      severity: severity,
      symptomDescription: symptoms,
      latitude: latitude,
      longitude: longitude,
      actionSteps: steps.isEmpty
          ? const <String>['Call emergency services and monitor the patient.']
          : steps,
    );
  }

  static TriageSeverity _proposeSeverity(
    PatientVitals vitals,
    String symptoms,
  ) {
    final lower = symptoms.toLowerCase();

    if (vitals.respiratoryRate <= 0 && vitals.heartRateBpm <= 0) {
      return TriageSeverity.blackDeceased;
    }
    if (TriageRules.isImmediate(vitals) ||
        lower.contains('unconscious') ||
        lower.contains('not breathing') ||
        lower.contains('cardiac arrest')) {
      return TriageSeverity.redImmediate;
    }
    if (lower.contains('severe burn') ||
        lower.contains('third degree') ||
        lower.contains('complex fracture') ||
        lower.contains('tourniquet') ||
        lower.contains('non-ambulatory')) {
      return TriageSeverity.yellowDelayed;
    }
    return TriageSeverity.greenMinor;
  }

  static String _buildQuery(String symptoms, TriageSeverity severity) {
    final lower = symptoms.toLowerCase();
    if (lower.contains('burn')) return 'second degree burn treatment';
    if (lower.contains('bleed')) {
      return 'severe bleeding direct pressure tourniquet';
    }
    if (lower.contains('fracture') || lower.contains('break')) {
      return 'fracture splint immobilize pain';
    }
    if (severity == TriageSeverity.redImmediate ||
        severity == TriageSeverity.blackDeceased) {
      return 'cpr adult emergency';
    }
    return 'first aid emergency';
  }
}
