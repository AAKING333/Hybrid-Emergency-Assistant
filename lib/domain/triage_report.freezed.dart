// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'triage_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TriageReport {

 String get patientId; DateTime get timestamp;@JsonKey(fromJson: _vitalsFromJson, toJson: _vitalsToJson) PatientVitals get vitals; TriageSeverity get severity; String get symptomDescription; double? get latitude; double? get longitude; List<String>? get actionSteps;
/// Create a copy of TriageReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TriageReportCopyWith<TriageReport> get copyWith => _$TriageReportCopyWithImpl<TriageReport>(this as TriageReport, _$identity);

  /// Serializes this TriageReport to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TriageReport;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TriageReport&&(identical(other.patientId, _this.patientId) || other.patientId == _this.patientId)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp)&&(identical(other.vitals, _this.vitals) || other.vitals == _this.vitals)&&(identical(other.severity, _this.severity) || other.severity == _this.severity)&&(identical(other.symptomDescription, _this.symptomDescription) || other.symptomDescription == _this.symptomDescription)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&const DeepCollectionEquality().equals(other.actionSteps, _this.actionSteps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TriageReport;
  return Object.hash(runtimeType,_this.patientId,_this.timestamp,_this.vitals,_this.severity,_this.symptomDescription,_this.latitude,_this.longitude,const DeepCollectionEquality().hash(_this.actionSteps));
}

@override
String toString() {
  final _this = this as TriageReport;
  return 'TriageReport(patientId: ${_this.patientId}, timestamp: ${_this.timestamp}, vitals: ${_this.vitals}, severity: ${_this.severity}, symptomDescription: ${_this.symptomDescription}, latitude: ${_this.latitude}, longitude: ${_this.longitude}, actionSteps: ${_this.actionSteps})';
}


}

/// @nodoc
abstract mixin class $TriageReportCopyWith<$Res>  {
  factory $TriageReportCopyWith(TriageReport value, $Res Function(TriageReport) _then) = _$TriageReportCopyWithImpl;
@useResult
$Res call({
 String patientId, DateTime timestamp,@JsonKey(fromJson: _vitalsFromJson, toJson: _vitalsToJson) PatientVitals vitals, TriageSeverity severity, String symptomDescription, double? latitude, double? longitude, List<String>? actionSteps
});


$PatientVitalsCopyWith<$Res> get vitals;

}
/// @nodoc
class _$TriageReportCopyWithImpl<$Res>
    implements $TriageReportCopyWith<$Res> {
  _$TriageReportCopyWithImpl(this._self, this._then);

  final TriageReport _self;
  final $Res Function(TriageReport) _then;

/// Create a copy of TriageReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? patientId = null,Object? timestamp = null,Object? vitals = null,Object? severity = null,Object? symptomDescription = null,Object? latitude = freezed,Object? longitude = freezed,Object? actionSteps = freezed,}) {
  return _then(TriageReport(
patientId: null == patientId ? _self.patientId : patientId // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,vitals: null == vitals ? _self.vitals : vitals // ignore: cast_nullable_to_non_nullable
as PatientVitals,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as TriageSeverity,symptomDescription: null == symptomDescription ? _self.symptomDescription : symptomDescription // ignore: cast_nullable_to_non_nullable
as String,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,actionSteps: freezed == actionSteps ? _self.actionSteps : actionSteps // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}
/// Create a copy of TriageReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PatientVitalsCopyWith<$Res> get vitals {
  
  return $PatientVitalsCopyWith<$Res>(_self.vitals, (value) {
    return _then(_self.copyWith(vitals: value));
  });
}
}


/// Adds pattern-matching-related methods to [TriageReport].
extension TriageReportPatterns on TriageReport {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TriageReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TriageReport() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TriageReport value)  $default,){
final _that = this;
switch (_that) {
case _TriageReport():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TriageReport value)?  $default,){
final _that = this;
switch (_that) {
case _TriageReport() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String patientId,  DateTime timestamp, @JsonKey(fromJson: _vitalsFromJson, toJson: _vitalsToJson)  PatientVitals vitals,  TriageSeverity severity,  String symptomDescription,  double? latitude,  double? longitude,  List<String>? actionSteps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TriageReport() when $default != null:
return $default(_that.patientId,_that.timestamp,_that.vitals,_that.severity,_that.symptomDescription,_that.latitude,_that.longitude,_that.actionSteps);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String patientId,  DateTime timestamp, @JsonKey(fromJson: _vitalsFromJson, toJson: _vitalsToJson)  PatientVitals vitals,  TriageSeverity severity,  String symptomDescription,  double? latitude,  double? longitude,  List<String>? actionSteps)  $default,) {final _that = this;
switch (_that) {
case _TriageReport():
return $default(_that.patientId,_that.timestamp,_that.vitals,_that.severity,_that.symptomDescription,_that.latitude,_that.longitude,_that.actionSteps);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String patientId,  DateTime timestamp, @JsonKey(fromJson: _vitalsFromJson, toJson: _vitalsToJson)  PatientVitals vitals,  TriageSeverity severity,  String symptomDescription,  double? latitude,  double? longitude,  List<String>? actionSteps)?  $default,) {final _that = this;
switch (_that) {
case _TriageReport() when $default != null:
return $default(_that.patientId,_that.timestamp,_that.vitals,_that.severity,_that.symptomDescription,_that.latitude,_that.longitude,_that.actionSteps);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TriageReport implements TriageReport {
  const _TriageReport({required this.patientId, required this.timestamp, @JsonKey(fromJson: _vitalsFromJson, toJson: _vitalsToJson) required this.vitals, required this.severity, required this.symptomDescription, this.latitude, this.longitude,  List<String>? actionSteps}): _actionSteps = actionSteps;
  factory _TriageReport.fromJson(Map<String, dynamic> json) => _$TriageReportFromJson(json);

@override final  String patientId;
@override final  DateTime timestamp;
@override@JsonKey(fromJson: _vitalsFromJson, toJson: _vitalsToJson) final  PatientVitals vitals;
@override final  TriageSeverity severity;
@override final  String symptomDescription;
@override final  double? latitude;
@override final  double? longitude;
 final  List<String>? _actionSteps;
@override List<String>? get actionSteps {
  final value = _actionSteps;
  if (value == null) return null;
  if (_actionSteps is EqualUnmodifiableListView) return _actionSteps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of TriageReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TriageReportCopyWith<_TriageReport> get copyWith => __$TriageReportCopyWithImpl<_TriageReport>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TriageReportToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TriageReport&&(identical(other.patientId, patientId) || other.patientId == patientId)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.vitals, vitals) || other.vitals == vitals)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.symptomDescription, symptomDescription) || other.symptomDescription == symptomDescription)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&const DeepCollectionEquality().equals(other.actionSteps, _actionSteps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,patientId,timestamp,vitals,severity,symptomDescription,latitude,longitude,const DeepCollectionEquality().hash(_actionSteps));
}

@override
String toString() {
    return 'TriageReport(patientId: $patientId, timestamp: $timestamp, vitals: $vitals, severity: $severity, symptomDescription: $symptomDescription, latitude: $latitude, longitude: $longitude, actionSteps: $actionSteps)';
}


}

/// @nodoc
abstract mixin class _$TriageReportCopyWith<$Res> implements $TriageReportCopyWith<$Res> {
  factory _$TriageReportCopyWith(_TriageReport value, $Res Function(_TriageReport) _then) = __$TriageReportCopyWithImpl;
@override @useResult
$Res call({
 String patientId, DateTime timestamp,@JsonKey(fromJson: _vitalsFromJson, toJson: _vitalsToJson) PatientVitals vitals, TriageSeverity severity, String symptomDescription, double? latitude, double? longitude, List<String>? actionSteps
});


@override $PatientVitalsCopyWith<$Res> get vitals;

}
/// @nodoc
class __$TriageReportCopyWithImpl<$Res>
    implements _$TriageReportCopyWith<$Res> {
  __$TriageReportCopyWithImpl(this._self, this._then);

  final _TriageReport _self;
  final $Res Function(_TriageReport) _then;

/// Create a copy of TriageReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? patientId = null,Object? timestamp = null,Object? vitals = null,Object? severity = null,Object? symptomDescription = null,Object? latitude = freezed,Object? longitude = freezed,Object? actionSteps = freezed,}) {
  return _then(_TriageReport(
patientId: null == patientId ? _self.patientId : patientId // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,vitals: null == vitals ? _self.vitals : vitals // ignore: cast_nullable_to_non_nullable
as PatientVitals,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as TriageSeverity,symptomDescription: null == symptomDescription ? _self.symptomDescription : symptomDescription // ignore: cast_nullable_to_non_nullable
as String,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,actionSteps: freezed == actionSteps ? _self._actionSteps : actionSteps // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

/// Create a copy of TriageReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PatientVitalsCopyWith<$Res> get vitals {
  
  return $PatientVitalsCopyWith<$Res>(_self.vitals, (value) {
    return _then(_self.copyWith(vitals: value));
  });
}
}

// dart format on
