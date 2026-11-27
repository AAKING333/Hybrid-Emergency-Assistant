// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patient_vitals.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PatientVitals _$PatientVitalsFromJson(Map<String, dynamic> json) =>
    _PatientVitals(
      heartRateBpm: (json['heartRateBpm'] as num).toInt(),
      respiratoryRate: (json['respiratoryRate'] as num).toInt(),
      systolicBp: (json['systolicBp'] as num?)?.toInt(),
      consciousness: $enumDecode(
        _$ConsciousnessLevelEnumMap,
        json['consciousness'],
      ),
    );

Map<String, dynamic> _$PatientVitalsToJson(_PatientVitals instance) =>
    <String, dynamic>{
      'heartRateBpm': instance.heartRateBpm,
      'respiratoryRate': instance.respiratoryRate,
      'systolicBp': instance.systolicBp,
      'consciousness': _$ConsciousnessLevelEnumMap[instance.consciousness]!,
    };

const _$ConsciousnessLevelEnumMap = {
  ConsciousnessLevel.alert: 'alert',
  ConsciousnessLevel.verbal: 'verbal',
  ConsciousnessLevel.pain: 'pain',
  ConsciousnessLevel.unresponsive: 'unresponsive',
};
