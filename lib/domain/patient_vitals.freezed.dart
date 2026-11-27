// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'patient_vitals.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PatientVitals {

 int get heartRateBpm; int get respiratoryRate; int? get systolicBp; ConsciousnessLevel get consciousness;
/// Create a copy of PatientVitals
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PatientVitalsCopyWith<PatientVitals> get copyWith => _$PatientVitalsCopyWithImpl<PatientVitals>(this as PatientVitals, _$identity);

  /// Serializes this PatientVitals to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PatientVitals;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PatientVitals&&(identical(other.heartRateBpm, _this.heartRateBpm) || other.heartRateBpm == _this.heartRateBpm)&&(identical(other.respiratoryRate, _this.respiratoryRate) || other.respiratoryRate == _this.respiratoryRate)&&(identical(other.systolicBp, _this.systolicBp) || other.systolicBp == _this.systolicBp)&&(identical(other.consciousness, _this.consciousness) || other.consciousness == _this.consciousness));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PatientVitals;
  return Object.hash(runtimeType,_this.heartRateBpm,_this.respiratoryRate,_this.systolicBp,_this.consciousness);
}

@override
String toString() {
  final _this = this as PatientVitals;
  return 'PatientVitals(heartRateBpm: ${_this.heartRateBpm}, respiratoryRate: ${_this.respiratoryRate}, systolicBp: ${_this.systolicBp}, consciousness: ${_this.consciousness})';
}


}

/// @nodoc
abstract mixin class $PatientVitalsCopyWith<$Res>  {
  factory $PatientVitalsCopyWith(PatientVitals value, $Res Function(PatientVitals) _then) = _$PatientVitalsCopyWithImpl;
@useResult
$Res call({
 int heartRateBpm, int respiratoryRate, int? systolicBp, ConsciousnessLevel consciousness
});




}
/// @nodoc
class _$PatientVitalsCopyWithImpl<$Res>
    implements $PatientVitalsCopyWith<$Res> {
  _$PatientVitalsCopyWithImpl(this._self, this._then);

  final PatientVitals _self;
  final $Res Function(PatientVitals) _then;

/// Create a copy of PatientVitals
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? heartRateBpm = null,Object? respiratoryRate = null,Object? systolicBp = freezed,Object? consciousness = null,}) {
  return _then(PatientVitals(
heartRateBpm: null == heartRateBpm ? _self.heartRateBpm : heartRateBpm // ignore: cast_nullable_to_non_nullable
as int,respiratoryRate: null == respiratoryRate ? _self.respiratoryRate : respiratoryRate // ignore: cast_nullable_to_non_nullable
as int,systolicBp: freezed == systolicBp ? _self.systolicBp : systolicBp // ignore: cast_nullable_to_non_nullable
as int?,consciousness: null == consciousness ? _self.consciousness : consciousness // ignore: cast_nullable_to_non_nullable
as ConsciousnessLevel,
  ));
}

}


/// Adds pattern-matching-related methods to [PatientVitals].
extension PatientVitalsPatterns on PatientVitals {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PatientVitals value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PatientVitals() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PatientVitals value)  $default,){
final _that = this;
switch (_that) {
case _PatientVitals():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PatientVitals value)?  $default,){
final _that = this;
switch (_that) {
case _PatientVitals() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int heartRateBpm,  int respiratoryRate,  int? systolicBp,  ConsciousnessLevel consciousness)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PatientVitals() when $default != null:
return $default(_that.heartRateBpm,_that.respiratoryRate,_that.systolicBp,_that.consciousness);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int heartRateBpm,  int respiratoryRate,  int? systolicBp,  ConsciousnessLevel consciousness)  $default,) {final _that = this;
switch (_that) {
case _PatientVitals():
return $default(_that.heartRateBpm,_that.respiratoryRate,_that.systolicBp,_that.consciousness);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int heartRateBpm,  int respiratoryRate,  int? systolicBp,  ConsciousnessLevel consciousness)?  $default,) {final _that = this;
switch (_that) {
case _PatientVitals() when $default != null:
return $default(_that.heartRateBpm,_that.respiratoryRate,_that.systolicBp,_that.consciousness);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PatientVitals implements PatientVitals {
  const _PatientVitals({required this.heartRateBpm, required this.respiratoryRate, this.systolicBp, required this.consciousness});
  factory _PatientVitals.fromJson(Map<String, dynamic> json) => _$PatientVitalsFromJson(json);

@override final  int heartRateBpm;
@override final  int respiratoryRate;
@override final  int? systolicBp;
@override final  ConsciousnessLevel consciousness;

/// Create a copy of PatientVitals
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PatientVitalsCopyWith<_PatientVitals> get copyWith => __$PatientVitalsCopyWithImpl<_PatientVitals>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PatientVitalsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PatientVitals&&(identical(other.heartRateBpm, heartRateBpm) || other.heartRateBpm == heartRateBpm)&&(identical(other.respiratoryRate, respiratoryRate) || other.respiratoryRate == respiratoryRate)&&(identical(other.systolicBp, systolicBp) || other.systolicBp == systolicBp)&&(identical(other.consciousness, consciousness) || other.consciousness == consciousness));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,heartRateBpm,respiratoryRate,systolicBp,consciousness);
}

@override
String toString() {
    return 'PatientVitals(heartRateBpm: $heartRateBpm, respiratoryRate: $respiratoryRate, systolicBp: $systolicBp, consciousness: $consciousness)';
}


}

/// @nodoc
abstract mixin class _$PatientVitalsCopyWith<$Res> implements $PatientVitalsCopyWith<$Res> {
  factory _$PatientVitalsCopyWith(_PatientVitals value, $Res Function(_PatientVitals) _then) = __$PatientVitalsCopyWithImpl;
@override @useResult
$Res call({
 int heartRateBpm, int respiratoryRate, int? systolicBp, ConsciousnessLevel consciousness
});




}
/// @nodoc
class __$PatientVitalsCopyWithImpl<$Res>
    implements _$PatientVitalsCopyWith<$Res> {
  __$PatientVitalsCopyWithImpl(this._self, this._then);

  final _PatientVitals _self;
  final $Res Function(_PatientVitals) _then;

/// Create a copy of PatientVitals
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? heartRateBpm = null,Object? respiratoryRate = null,Object? systolicBp = freezed,Object? consciousness = null,}) {
  return _then(_PatientVitals(
heartRateBpm: null == heartRateBpm ? _self.heartRateBpm : heartRateBpm // ignore: cast_nullable_to_non_nullable
as int,respiratoryRate: null == respiratoryRate ? _self.respiratoryRate : respiratoryRate // ignore: cast_nullable_to_non_nullable
as int,systolicBp: freezed == systolicBp ? _self.systolicBp : systolicBp // ignore: cast_nullable_to_non_nullable
as int?,consciousness: null == consciousness ? _self.consciousness : consciousness // ignore: cast_nullable_to_non_nullable
as ConsciousnessLevel,
  ));
}


}

// dart format on
