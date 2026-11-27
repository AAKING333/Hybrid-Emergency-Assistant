import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:rescue_agent/domain/ble/distress_payload.dart';
import 'package:rescue_agent/domain/consciousness_level.dart';
import 'package:rescue_agent/domain/patient_vitals.dart';
import 'package:rescue_agent/domain/triage_report.dart';
import 'package:rescue_agent/domain/triage_severity.dart';
import 'package:rescue_agent/infrastructure/cbor_compressor_service.dart';

void main() {
  const compressor = CBORCompressorService();

  DistressPayload payload({
    int hopCount = 2,
    double latitude = 51.5,
    double longitude = -0.125,
  }) {
    return DistressPayload(
      patientId: '550e8400-e29b-41d4-a716-446655440000',
      timestamp: 1764243600123,
      latitude: latitude,
      longitude: longitude,
      severity: DistressSeverityCode.redImmediate,
      vitalFlags: DistressVitalFlag.pulsePresent |
          DistressVitalFlag.breathingPresent |
          DistressVitalFlag.conscious,
      hopCount: hopCount,
    );
  }

  group('CBORCompressorService', () {
    test('encodes a distress payload in under 100 bytes', () {
      final packet = compressor.encode(payload());

      expect(packet.length, lessThanOrEqualTo(100));
      expect(packet.length, lessThanOrEqualTo(60));
      expect(packet[0], 0x88, reason: 'CBOR array header with 8 fields');
      expect(packet[1], CBORCompressorService.protocolVersion);
    });

    test('round-trips every field without loss', () {
      final original = payload();
      final decoded = compressor.decode(compressor.encode(original));

      expect(decoded, original);
      expect(decoded.version, 1);
      expect(decoded.patientId, original.patientId);
      expect(decoded.timestamp, original.timestamp);
      expect(decoded.latitude, original.latitude);
      expect(decoded.longitude, original.longitude);
      expect(decoded.severity, DistressSeverityCode.redImmediate);
      expect(decoded.vitalFlags, original.vitalFlags);
      expect(decoded.hopCount, 2);
    });

    test('keeps realistic coordinates within float32 tolerance', () {
      final original = payload(latitude: 40.7128, longitude: -74.006);
      final decoded = compressor.decode(compressor.encode(original));

      expect(decoded.latitude, closeTo(40.7128, 0.00001));
      expect(decoded.longitude, closeTo(-74.006, 0.00001));
    });

    test('rejects an unknown protocol version byte', () {
      final packet = compressor.encode(payload());
      packet[1] = 9;

      expect(
        () => compressor.decode(packet),
        throwsA(
          isA<FormatException>().having(
            (error) => error.message,
            'message',
            contains('Unsupported distress protocol version'),
          ),
        ),
      );
    });

    test('rejects truncated and empty packets', () {
      final packet = compressor.encode(payload());

      expect(
        () => compressor.decode(Uint8List.sublistView(packet, 0, packet.length - 1)),
        throwsA(isA<FormatException>()),
      );
      expect(
        () => compressor.decode(Uint8List(0)),
        throwsA(isA<FormatException>()),
      );
    });

    test('maps a full TriageReport to the compact relay subset', () {
      final report = TriageReport(
        patientId: '550e8400-e29b-41d4-a716-446655440000',
        timestamp: DateTime.utc(2026, 11, 27, 15, 0),
        vitals: PatientVitals(
          heartRateBpm: 0,
          respiratoryRate: 0,
          consciousness: ConsciousnessLevel.unresponsive,
        ),
        severity: TriageSeverity.blackDeceased,
        symptomDescription: 'No pulse or breathing.',
        latitude: 10.5,
        longitude: 20.25,
      );

      final compact = report.toDistressPayload(hopCount: 1);
      final decoded = compressor.decode(compressor.encode(compact));
      final restored = decoded.toTriageReport();

      expect(compact.severity, DistressSeverityCode.blackDeceased);
      expect(compact.vitalFlags, 0);
      expect(decoded.hopCount, 1);
      expect(restored.severity, TriageSeverity.blackDeceased);
      expect(restored.vitals.heartRateBpm, 0);
      expect(restored.latitude, 10.5);
    });
  });
}
