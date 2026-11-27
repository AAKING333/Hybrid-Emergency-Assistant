// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'intake_notifier.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$IntakeState {

 String get patientId; int get heartRate; int get respiratoryRate; int get systolicBp; ConsciousnessLevel get consciousness; String get symptomDescription; bool get voiceEnabled;
/// Create a copy of IntakeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IntakeStateCopyWith<IntakeState> get copyWith => _$IntakeStateCopyWithImpl<IntakeState>(this as IntakeState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as IntakeState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IntakeState&&(identical(other.patientId, _this.patientId) || other.patientId == _this.patientId)&&(identical(other.heartRate, _this.heartRate) || other.heartRate == _this.heartRate)&&(identical(other.respiratoryRate, _this.respiratoryRate) || other.respiratoryRate == _this.respiratoryRate)&&(identical(other.systolicBp, _this.systolicBp) || other.systolicBp == _this.systolicBp)&&(identical(other.consciousness, _this.consciousness) || other.consciousness == _this.consciousness)&&(identical(other.symptomDescription, _this.symptomDescription) || other.symptomDescription == _this.symptomDescription)&&(identical(other.voiceEnabled, _this.voiceEnabled) || other.voiceEnabled == _this.voiceEnabled));
}


@override
int get hashCode {
  final _this = this as IntakeState;
  return Object.hash(runtimeType,_this.patientId,_this.heartRate,_this.respiratoryRate,_this.systolicBp,_this.consciousness,_this.symptomDescription,_this.voiceEnabled);
}

@override
String toString() {
  final _this = this as IntakeState;
  return 'IntakeState(patientId: ${_this.patientId}, heartRate: ${_this.heartRate}, respiratoryRate: ${_this.respiratoryRate}, systolicBp: ${_this.systolicBp}, consciousness: ${_this.consciousness}, symptomDescription: ${_this.symptomDescription}, voiceEnabled: ${_this.voiceEnabled})';
}


}

/// @nodoc
abstract mixin class $IntakeStateCopyWith<$Res>  {
  factory $IntakeStateCopyWith(IntakeState value, $Res Function(IntakeState) _then) = _$IntakeStateCopyWithImpl;
@useResult
$Res call({
 String patientId, int heartRate, int respiratoryRate, int systolicBp, ConsciousnessLevel consciousness, String symptomDescription, bool voiceEnabled
});




}
/// @nodoc
class _$IntakeStateCopyWithImpl<$Res>
    implements $IntakeStateCopyWith<$Res> {
  _$IntakeStateCopyWithImpl(this._self, this._then);

  final IntakeState _self;
  final $Res Function(IntakeState) _then;

/// Create a copy of IntakeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? patientId = null,Object? heartRate = null,Object? respiratoryRate = null,Object? systolicBp = null,Object? consciousness = null,Object? symptomDescription = null,Object? voiceEnabled = null,}) {
  return _then(IntakeState(
patientId: null == patientId ? _self.patientId : patientId // ignore: cast_nullable_to_non_nullable
as String,heartRate: null == heartRate ? _self.heartRate : heartRate // ignore: cast_nullable_to_non_nullable
as int,respiratoryRate: null == respiratoryRate ? _self.respiratoryRate : respiratoryRate // ignore: cast_nullable_to_non_nullable
as int,systolicBp: null == systolicBp ? _self.systolicBp : systolicBp // ignore: cast_nullable_to_non_nullable
as int,consciousness: null == consciousness ? _self.consciousness : consciousness // ignore: cast_nullable_to_non_nullable
as ConsciousnessLevel,symptomDescription: null == symptomDescription ? _self.symptomDescription : symptomDescription // ignore: cast_nullable_to_non_nullable
as String,voiceEnabled: null == voiceEnabled ? _self.voiceEnabled : voiceEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [IntakeState].
extension IntakeStatePatterns on IntakeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IntakeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IntakeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IntakeState value)  $default,){
final _that = this;
switch (_that) {
case _IntakeState():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IntakeState value)?  $default,){
final _that = this;
switch (_that) {
case _IntakeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String patientId,  int heartRate,  int respiratoryRate,  int systolicBp,  ConsciousnessLevel consciousness,  String symptomDescription,  bool voiceEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IntakeState() when $default != null:
return $default(_that.patientId,_that.heartRate,_that.respiratoryRate,_that.systolicBp,_that.consciousness,_that.symptomDescription,_that.voiceEnabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String patientId,  int heartRate,  int respiratoryRate,  int systolicBp,  ConsciousnessLevel consciousness,  String symptomDescription,  bool voiceEnabled)  $default,) {final _that = this;
switch (_that) {
case _IntakeState():
return $default(_that.patientId,_that.heartRate,_that.respiratoryRate,_that.systolicBp,_that.consciousness,_that.symptomDescription,_that.voiceEnabled);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String patientId,  int heartRate,  int respiratoryRate,  int systolicBp,  ConsciousnessLevel consciousness,  String symptomDescription,  bool voiceEnabled)?  $default,) {final _that = this;
switch (_that) {
case _IntakeState() when $default != null:
return $default(_that.patientId,_that.heartRate,_that.respiratoryRate,_that.systolicBp,_that.consciousness,_that.symptomDescription,_that.voiceEnabled);case _:
  return null;

}
}

}

/// @nodoc


class _IntakeState implements IntakeState {
  const _IntakeState({required this.patientId, this.heartRate = 80, this.respiratoryRate = 16, this.systolicBp = 120, this.consciousness = ConsciousnessLevel.alert, this.symptomDescription = '', this.voiceEnabled = false});
  

@override final  String patientId;
@override@JsonKey() final  int heartRate;
@override@JsonKey() final  int respiratoryRate;
@override@JsonKey() final  int systolicBp;
@override@JsonKey() final  ConsciousnessLevel consciousness;
@override@JsonKey() final  String symptomDescription;
@override@JsonKey() final  bool voiceEnabled;

/// Create a copy of IntakeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IntakeStateCopyWith<_IntakeState> get copyWith => __$IntakeStateCopyWithImpl<_IntakeState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IntakeState&&(identical(other.patientId, patientId) || other.patientId == patientId)&&(identical(other.heartRate, heartRate) || other.heartRate == heartRate)&&(identical(other.respiratoryRate, respiratoryRate) || other.respiratoryRate == respiratoryRate)&&(identical(other.systolicBp, systolicBp) || other.systolicBp == systolicBp)&&(identical(other.consciousness, consciousness) || other.consciousness == consciousness)&&(identical(other.symptomDescription, symptomDescription) || other.symptomDescription == symptomDescription)&&(identical(other.voiceEnabled, voiceEnabled) || other.voiceEnabled == voiceEnabled));
}


@override
int get hashCode {
    return Object.hash(runtimeType,patientId,heartRate,respiratoryRate,systolicBp,consciousness,symptomDescription,voiceEnabled);
}

@override
String toString() {
    return 'IntakeState(patientId: $patientId, heartRate: $heartRate, respiratoryRate: $respiratoryRate, systolicBp: $systolicBp, consciousness: $consciousness, symptomDescription: $symptomDescription, voiceEnabled: $voiceEnabled)';
}


}

/// @nodoc
abstract mixin class _$IntakeStateCopyWith<$Res> implements $IntakeStateCopyWith<$Res> {
  factory _$IntakeStateCopyWith(_IntakeState value, $Res Function(_IntakeState) _then) = __$IntakeStateCopyWithImpl;
@override @useResult
$Res call({
 String patientId, int heartRate, int respiratoryRate, int systolicBp, ConsciousnessLevel consciousness, String symptomDescription, bool voiceEnabled
});




}
/// @nodoc
class __$IntakeStateCopyWithImpl<$Res>
    implements _$IntakeStateCopyWith<$Res> {
  __$IntakeStateCopyWithImpl(this._self, this._then);

  final _IntakeState _self;
  final $Res Function(_IntakeState) _then;

/// Create a copy of IntakeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? patientId = null,Object? heartRate = null,Object? respiratoryRate = null,Object? systolicBp = null,Object? consciousness = null,Object? symptomDescription = null,Object? voiceEnabled = null,}) {
  return _then(_IntakeState(
patientId: null == patientId ? _self.patientId : patientId // ignore: cast_nullable_to_non_nullable
as String,heartRate: null == heartRate ? _self.heartRate : heartRate // ignore: cast_nullable_to_non_nullable
as int,respiratoryRate: null == respiratoryRate ? _self.respiratoryRate : respiratoryRate // ignore: cast_nullable_to_non_nullable
as int,systolicBp: null == systolicBp ? _self.systolicBp : systolicBp // ignore: cast_nullable_to_non_nullable
as int,consciousness: null == consciousness ? _self.consciousness : consciousness // ignore: cast_nullable_to_non_nullable
as ConsciousnessLevel,symptomDescription: null == symptomDescription ? _self.symptomDescription : symptomDescription // ignore: cast_nullable_to_non_nullable
as String,voiceEnabled: null == voiceEnabled ? _self.voiceEnabled : voiceEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
