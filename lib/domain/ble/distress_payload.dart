import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

import '../consciousness_level.dart';
import '../patient_vitals.dart';
import '../triage_report.dart';
import '../triage_severity.dart';

part 'distress_payload.freezed.dart';

/// Wire codes for the START triage severity in a BLE distress packet.
abstract final class DistressSeverityCode {
  static const int redImmediate = 0;
  static const int yellowDelayed = 1;
  static const int greenMinor = 2;
  static const int blackDeceased = 3;

  static int fromDomain(TriageSeverity severity) => switch (severity) {
        TriageSeverity.redImmediate => redImmediate,
        TriageSeverity.yellowDelayed => yellowDelayed,
        TriageSeverity.greenMinor => greenMinor,
        TriageSeverity.blackDeceased => blackDeceased,
      };

  static TriageSeverity toDomain(int code) => switch (code) {
        redImmediate => TriageSeverity.redImmediate,
        yellowDelayed => TriageSeverity.yellowDelayed,
        greenMinor => TriageSeverity.greenMinor,
        blackDeceased => TriageSeverity.blackDeceased,
        _ => TriageSeverity.yellowDelayed,
      };
}

/// Bit positions in the compact vital state byte.
abstract final class DistressVitalFlag {
  static const int pulsePresent = 1 << 0;
  static const int breathingPresent = 1 << 1;
  static const int conscious = 1 << 2;

  static int fromVitals(PatientVitals vitals) {
    var flags = 0;
    if (vitals.heartRateBpm > 0) flags |= pulsePresent;
    if (vitals.respiratoryRate > 0) flags |= breathingPresent;
    if (vitals.consciousness != ConsciousnessLevel.unresponsive) {
      flags |= conscious;
    }
    return flags;
  }

  static bool has(int flags, int flag) => (flags & flag) != 0;
}

/// Compact telemetry subset encoded into a CBOR packet for BLE relay.
///
/// The payload deliberately omits free text so that a packet stays well under
/// the 100-byte BLE advertisement budget. The full report stays in local Isar.
@freezed
abstract class DistressPayload with _$DistressPayload {
  const factory DistressPayload({
    /// Protocol version byte; increment when the binary layout changes.
    @Default(1) int version,

    /// Canonical UUID string, stored on the wire as 16 raw bytes.
    required String patientId,

    /// UTC epoch milliseconds (uint64 on the wire).
    required int timestamp,

    required double latitude,
    required double longitude,

    /// One of [DistressSeverityCode] values (uint8 on the wire).
    required int severity,

    /// Bitmask from [DistressVitalFlag] (uint8 on the wire).
    required int vitalFlags,

    /// Number of peers that have already relayed this signal.
    @Default(0) int hopCount,
  }) = _DistressPayload;
}

/// Converts compact peer signals back into cacheable domain reports.
extension DistressPayloadX on DistressPayload {
  TriageSeverity get triageSeverity => DistressSeverityCode.toDomain(severity);

  TriageReport toTriageReport() {
    final hasPulse = DistressVitalFlag.has(
      vitalFlags,
      DistressVitalFlag.pulsePresent,
    );
    final hasBreathing = DistressVitalFlag.has(
      vitalFlags,
      DistressVitalFlag.breathingPresent,
    );
    final isConscious = DistressVitalFlag.has(
      vitalFlags,
      DistressVitalFlag.conscious,
    );

    return TriageReport(
      patientId: patientId,
      timestamp: DateTime.fromMillisecondsSinceEpoch(timestamp, isUtc: true),
      vitals: PatientVitals(
        heartRateBpm: hasPulse ? 80 : 0,
        respiratoryRate: hasBreathing ? 16 : 0,
        consciousness: isConscious
            ? ConsciousnessLevel.alert
            : ConsciousnessLevel.unresponsive,
      ),
      severity: triageSeverity,
      symptomDescription: 'Relayed peer distress signal (hop $hopCount).',
      latitude: latitude,
      longitude: longitude,
      actionSteps: const <String>['Locate the patient and verify their condition.'],
    );
  }
}

/// Reduces a full report to the compact relay subset.
extension TriageReportBleX on TriageReport {
  DistressPayload toDistressPayload({int hopCount = 0}) {
    return DistressPayload(
      patientId: _uuidString(patientId),
      timestamp: timestamp.toUtc().millisecondsSinceEpoch,
      latitude: latitude ?? 0,
      longitude: longitude ?? 0,
      severity: DistressSeverityCode.fromDomain(severity),
      vitalFlags: DistressVitalFlag.fromVitals(vitals),
      hopCount: hopCount,
    );
  }
}

/// Maps an arbitrary patient identifier onto a stable 16-byte UUID so that
/// non-UUID test/report identifiers can still be relayed losslessly enough
/// for deduplication and local caching.
String _uuidString(String patientId) {
  try {
    Uuid.parseHex128AsByteList(patientId);
    return patientId.toLowerCase();
  } on FormatException {
    return Uuid().v5(Namespace.oid.value, patientId);
  }
}
