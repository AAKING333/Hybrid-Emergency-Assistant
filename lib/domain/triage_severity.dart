import 'package:json_annotation/json_annotation.dart';

/// START triage priority levels defined by the RescueAgent triage protocol.
enum TriageSeverity {
  @JsonValue('RED_IMMEDIATE')
  redImmediate,

  @JsonValue('YELLOW_DELAYED')
  yellowDelayed,

  @JsonValue('GREEN_MINOR')
  greenMinor,

  @JsonValue('BLACK_DECEASED')
  blackDeceased;
}

extension TriageSeverityX on TriageSeverity {
  /// Protocol code used in JSON payloads and BLE distress packets.
  String get code => switch (this) {
        TriageSeverity.redImmediate => 'RED_IMMEDIATE',
        TriageSeverity.yellowDelayed => 'YELLOW_DELAYED',
        TriageSeverity.greenMinor => 'GREEN_MINOR',
        TriageSeverity.blackDeceased => 'BLACK_DECEASED',
      };
}

/// Parses a protocol severity code, falling back to YELLOW_DELAYED.
TriageSeverity severityFromCode(String code) {
  return TriageSeverity.values.firstWhere(
    (severity) => severity.code == code,
    orElse: () => TriageSeverity.yellowDelayed,
  );
}
