import 'package:freezed_annotation/freezed_annotation.dart';

import 'patient_vitals.dart';
import 'triage_severity.dart';

part 'triage_report.freezed.dart';
part 'triage_report.g.dart';

PatientVitals _vitalsFromJson(Object? json) =>
    PatientVitals.fromJson(json as Map<String, dynamic>);

Map<String, dynamic> _vitalsToJson(PatientVitals vitals) => vitals.toJson();

/// Structured triage output produced by either the online or offline engine.
@freezed
abstract class TriageReport with _$TriageReport {
  const factory TriageReport({
    required String patientId,
    required DateTime timestamp,
    @JsonKey(fromJson: _vitalsFromJson, toJson: _vitalsToJson)
    required PatientVitals vitals,
    required TriageSeverity severity,
    required String symptomDescription,
    double? latitude,
    double? longitude,
    List<String>? actionSteps,
  }) = _TriageReport;

  factory TriageReport.fromJson(Map<String, dynamic> json) =>
      _$TriageReportFromJson(json);
}
