import 'dart:convert';

import 'package:isar_community/isar.dart';

import '../domain/triage_report.dart';

part 'stored_report.g.dart';

/// Isar persistence record for a [TriageReport].
///
/// The full domain object is kept as JSON in [payload] so a report can be
/// restored losslessly, while the indexed scalar fields allow cheap local
/// queries without decoding every payload.
@collection
class StoredReport {
  StoredReport({
    this.id,
    required this.patientId,
    required this.timestamp,
    required this.severity,
    required this.latitude,
    required this.longitude,
    required this.symptomDescription,
    required this.payload,
  });

  Id? id;

  @Index()
  String patientId;

  DateTime timestamp;

  @Index()
  String severity;

  double? latitude;
  double? longitude;
  String symptomDescription;
  String payload;

  factory StoredReport.fromReport(TriageReport report) {
    return StoredReport(
      patientId: report.patientId,
      timestamp: report.timestamp,
      severity: report.severity.name,
      latitude: report.latitude,
      longitude: report.longitude,
      symptomDescription: report.symptomDescription,
      payload: jsonEncode(report.toJson()),
    );
  }

  TriageReport toReport() {
    final decoded = jsonDecode(payload) as Map<String, dynamic>;
    return TriageReport.fromJson(decoded);
  }
}
