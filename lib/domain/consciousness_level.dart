import 'package:json_annotation/json_annotation.dart';

/// AVPU consciousness scale used during rapid vital capture.
enum ConsciousnessLevel {
  @JsonValue('alert')
  alert,

  @JsonValue('verbal')
  verbal,

  @JsonValue('pain')
  pain,

  @JsonValue('unresponsive')
  unresponsive;
}
