// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'distress_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DistressPayload {

/// Protocol version byte; increment when the binary layout changes.
 int get version;/// Canonical UUID string, stored on the wire as 16 raw bytes.
 String get patientId;/// UTC epoch milliseconds (uint64 on the wire).
 int get timestamp; double get latitude; double get longitude;/// One of [DistressSeverityCode] values (uint8 on the wire).
 int get severity;/// Bitmask from [DistressVitalFlag] (uint8 on the wire).
 int get vitalFlags;/// Number of peers that have already relayed this signal.
 int get hopCount;
/// Create a copy of DistressPayload
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DistressPayloadCopyWith<DistressPayload> get copyWith => _$DistressPayloadCopyWithImpl<DistressPayload>(this as DistressPayload, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DistressPayload;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DistressPayload&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.patientId, _this.patientId) || other.patientId == _this.patientId)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.severity, _this.severity) || other.severity == _this.severity)&&(identical(other.vitalFlags, _this.vitalFlags) || other.vitalFlags == _this.vitalFlags)&&(identical(other.hopCount, _this.hopCount) || other.hopCount == _this.hopCount));
}


@override
int get hashCode {
  final _this = this as DistressPayload;
  return Object.hash(runtimeType,_this.version,_this.patientId,_this.timestamp,_this.latitude,_this.longitude,_this.severity,_this.vitalFlags,_this.hopCount);
}

@override
String toString() {
  final _this = this as DistressPayload;
  return 'DistressPayload(version: ${_this.version}, patientId: ${_this.patientId}, timestamp: ${_this.timestamp}, latitude: ${_this.latitude}, longitude: ${_this.longitude}, severity: ${_this.severity}, vitalFlags: ${_this.vitalFlags}, hopCount: ${_this.hopCount})';
}


}

/// @nodoc
abstract mixin class $DistressPayloadCopyWith<$Res>  {
  factory $DistressPayloadCopyWith(DistressPayload value, $Res Function(DistressPayload) _then) = _$DistressPayloadCopyWithImpl;
@useResult
$Res call({
 int version, String patientId, int timestamp, double latitude, double longitude, int severity, int vitalFlags, int hopCount
});




}
/// @nodoc
class _$DistressPayloadCopyWithImpl<$Res>
    implements $DistressPayloadCopyWith<$Res> {
  _$DistressPayloadCopyWithImpl(this._self, this._then);

  final DistressPayload _self;
  final $Res Function(DistressPayload) _then;

/// Create a copy of DistressPayload
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? version = null,Object? patientId = null,Object? timestamp = null,Object? latitude = null,Object? longitude = null,Object? severity = null,Object? vitalFlags = null,Object? hopCount = null,}) {
  return _then(DistressPayload(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,patientId: null == patientId ? _self.patientId : patientId // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as int,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as int,vitalFlags: null == vitalFlags ? _self.vitalFlags : vitalFlags // ignore: cast_nullable_to_non_nullable
as int,hopCount: null == hopCount ? _self.hopCount : hopCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DistressPayload].
extension DistressPayloadPatterns on DistressPayload {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DistressPayload value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DistressPayload() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DistressPayload value)  $default,){
final _that = this;
switch (_that) {
case _DistressPayload():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DistressPayload value)?  $default,){
final _that = this;
switch (_that) {
case _DistressPayload() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int version,  String patientId,  int timestamp,  double latitude,  double longitude,  int severity,  int vitalFlags,  int hopCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DistressPayload() when $default != null:
return $default(_that.version,_that.patientId,_that.timestamp,_that.latitude,_that.longitude,_that.severity,_that.vitalFlags,_that.hopCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int version,  String patientId,  int timestamp,  double latitude,  double longitude,  int severity,  int vitalFlags,  int hopCount)  $default,) {final _that = this;
switch (_that) {
case _DistressPayload():
return $default(_that.version,_that.patientId,_that.timestamp,_that.latitude,_that.longitude,_that.severity,_that.vitalFlags,_that.hopCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int version,  String patientId,  int timestamp,  double latitude,  double longitude,  int severity,  int vitalFlags,  int hopCount)?  $default,) {final _that = this;
switch (_that) {
case _DistressPayload() when $default != null:
return $default(_that.version,_that.patientId,_that.timestamp,_that.latitude,_that.longitude,_that.severity,_that.vitalFlags,_that.hopCount);case _:
  return null;

}
}

}

/// @nodoc


class _DistressPayload implements DistressPayload {
  const _DistressPayload({this.version = 1, required this.patientId, required this.timestamp, required this.latitude, required this.longitude, required this.severity, required this.vitalFlags, this.hopCount = 0});
  

/// Protocol version byte; increment when the binary layout changes.
@override@JsonKey() final  int version;
/// Canonical UUID string, stored on the wire as 16 raw bytes.
@override final  String patientId;
/// UTC epoch milliseconds (uint64 on the wire).
@override final  int timestamp;
@override final  double latitude;
@override final  double longitude;
/// One of [DistressSeverityCode] values (uint8 on the wire).
@override final  int severity;
/// Bitmask from [DistressVitalFlag] (uint8 on the wire).
@override final  int vitalFlags;
/// Number of peers that have already relayed this signal.
@override@JsonKey() final  int hopCount;

/// Create a copy of DistressPayload
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DistressPayloadCopyWith<_DistressPayload> get copyWith => __$DistressPayloadCopyWithImpl<_DistressPayload>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DistressPayload&&(identical(other.version, version) || other.version == version)&&(identical(other.patientId, patientId) || other.patientId == patientId)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.vitalFlags, vitalFlags) || other.vitalFlags == vitalFlags)&&(identical(other.hopCount, hopCount) || other.hopCount == hopCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,version,patientId,timestamp,latitude,longitude,severity,vitalFlags,hopCount);
}

@override
String toString() {
    return 'DistressPayload(version: $version, patientId: $patientId, timestamp: $timestamp, latitude: $latitude, longitude: $longitude, severity: $severity, vitalFlags: $vitalFlags, hopCount: $hopCount)';
}


}

/// @nodoc
abstract mixin class _$DistressPayloadCopyWith<$Res> implements $DistressPayloadCopyWith<$Res> {
  factory _$DistressPayloadCopyWith(_DistressPayload value, $Res Function(_DistressPayload) _then) = __$DistressPayloadCopyWithImpl;
@override @useResult
$Res call({
 int version, String patientId, int timestamp, double latitude, double longitude, int severity, int vitalFlags, int hopCount
});




}
/// @nodoc
class __$DistressPayloadCopyWithImpl<$Res>
    implements _$DistressPayloadCopyWith<$Res> {
  __$DistressPayloadCopyWithImpl(this._self, this._then);

  final _DistressPayload _self;
  final $Res Function(_DistressPayload) _then;

/// Create a copy of DistressPayload
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? version = null,Object? patientId = null,Object? timestamp = null,Object? latitude = null,Object? longitude = null,Object? severity = null,Object? vitalFlags = null,Object? hopCount = null,}) {
  return _then(_DistressPayload(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,patientId: null == patientId ? _self.patientId : patientId // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as int,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as int,vitalFlags: null == vitalFlags ? _self.vitalFlags : vitalFlags // ignore: cast_nullable_to_non_nullable
as int,hopCount: null == hopCount ? _self.hopCount : hopCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
