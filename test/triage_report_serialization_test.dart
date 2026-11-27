import 'package:flutter_test/flutter_test.dart';
import 'package:rescue_agent/domain/consciousness_level.dart';
import 'package:rescue_agent/domain/patient_vitals.dart';
import 'package:rescue_agent/domain/triage_report.dart';
import 'package:rescue_agent/domain/triage_severity.dart';

void main() {
  const vitals = PatientVitals(
    heartRateBpm: 128,
    respiratoryRate: 34,
    systolicBp: 82,
    consciousness: ConsciousnessLevel.unresponsive,
  );

  final report = TriageReport(
    patientId: '9f8f7c20-8d1a-4c9b-a3d2-1e7b5a0c44ff',
    timestamp: DateTime.utc(2026, 11, 27, 12, 34, 56, 789, 123),
    vitals: vitals,
    severity: TriageSeverity.redImmediate,
    symptomDescription: 'Unresponsive, no radial pulse, shallow breathing.',
    latitude: 31.5204,
    longitude: 74.3587,
  );

  group('TriageReport JSON serialization', () {
    test('round-trips every field without loss', () {
      final json = report.toJson();
      final restored = TriageReport.fromJson(json);

      expect(restored, report);
      expect(restored.timestamp, report.timestamp);
      expect(restored.vitals, vitals);
      expect(restored.latitude, 31.5204);
      expect(restored.longitude, 74.3587);
    });

    test('emits protocol severity codes and AVPU values', () {
      final json = report.toJson();

      expect(json['severity'], 'RED_IMMEDIATE');
      expect(json['timestamp'], '2026-11-27T12:34:56.789123Z');
      expect(json['vitals']['consciousness'], 'unresponsive');
    });

    test('deserializes an engine payload with omitted GPS coordinates', () {
      final decoded = TriageReport.fromJson(<String, dynamic>{
        'patientId': 'local-001',
        'timestamp': '2026-11-27T09:00:00.000Z',
        'vitals': <String, dynamic>{
          'heartRateBpm': 88,
          'respiratoryRate': 18,
          'systolicBp': 120,
          'consciousness': 'alert',
        },
        'severity': 'GREEN_MINOR',
        'symptomDescription': 'Minor cut on left forearm.',
      });

      expect(decoded.severity, TriageSeverity.greenMinor);
      expect(decoded.vitals.consciousness, ConsciousnessLevel.alert);
      expect(decoded.latitude, isNull);
      expect(decoded.longitude, isNull);
    });
  });
}
