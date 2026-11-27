// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'triage_report.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TriageReport _$TriageReportFromJson(Map<String, dynamic> json) =>
    _TriageReport(
      patientId: json['patientId'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      vitals: _vitalsFromJson(json['vitals']),
      severity: $enumDecode(_$TriageSeverityEnumMap, json['severity']),
      symptomDescription: json['symptomDescription'] as String,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      actionSteps: (json['actionSteps'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$TriageReportToJson(_TriageReport instance) =>
    <String, dynamic>{
      'patientId': instance.patientId,
      'timestamp': instance.timestamp.toIso8601String(),
      'vitals': _vitalsToJson(instance.vitals),
      'severity': _$TriageSeverityEnumMap[instance.severity]!,
      'symptomDescription': instance.symptomDescription,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'actionSteps': instance.actionSteps,
    };

const _$TriageSeverityEnumMap = {
  TriageSeverity.redImmediate: 'RED_IMMEDIATE',
  TriageSeverity.yellowDelayed: 'YELLOW_DELAYED',
  TriageSeverity.greenMinor: 'GREEN_MINOR',
  TriageSeverity.blackDeceased: 'BLACK_DECEASED',
};
