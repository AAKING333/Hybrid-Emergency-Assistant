import 'package:freezed_annotation/freezed_annotation.dart';

import 'consciousness_level.dart';

part 'patient_vitals.freezed.dart';
part 'patient_vitals.g.dart';

/// Vital signs captured during the emergency diagnostic intake.
@freezed
abstract class PatientVitals with _$PatientVitals {
  const factory PatientVitals({
    required int heartRateBpm,
    required int respiratoryRate,
    int? systolicBp,
    required ConsciousnessLevel consciousness,
  }) = _PatientVitals;

  factory PatientVitals.fromJson(Map<String, dynamic> json) =>
      _$PatientVitalsFromJson(json);
}
