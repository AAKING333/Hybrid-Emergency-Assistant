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
