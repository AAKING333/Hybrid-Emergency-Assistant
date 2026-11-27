// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ble_connection_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BleConnectionState {

 BleConnectionStatus get status; String? get deviceId; String? get message;
/// Create a copy of BleConnectionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BleConnectionStateCopyWith<BleConnectionState> get copyWith => _$BleConnectionStateCopyWithImpl<BleConnectionState>(this as BleConnectionState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BleConnectionState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BleConnectionState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.deviceId, _this.deviceId) || other.deviceId == _this.deviceId)&&(identical(other.message, _this.message) || other.message == _this.message));
}


@override
int get hashCode {
  final _this = this as BleConnectionState;
  return Object.hash(runtimeType,_this.status,_this.deviceId,_this.message);
}

@override
String toString() {
  final _this = this as BleConnectionState;
  return 'BleConnectionState(status: ${_this.status}, deviceId: ${_this.deviceId}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $BleConnectionStateCopyWith<$Res>  {
  factory $BleConnectionStateCopyWith(BleConnectionState value, $Res Function(BleConnectionState) _then) = _$BleConnectionStateCopyWithImpl;
@useResult
$Res call({
 BleConnectionStatus status, String? deviceId, String? message
});




}
/// @nodoc
class _$BleConnectionStateCopyWithImpl<$Res>
    implements $BleConnectionStateCopyWith<$Res> {
  _$BleConnectionStateCopyWithImpl(this._self, this._then);

  final BleConnectionState _self;
  final $Res Function(BleConnectionState) _then;

/// Create a copy of BleConnectionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? deviceId = freezed,Object? message = freezed,}) {
  return _then(BleConnectionState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BleConnectionStatus,deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BleConnectionState].
extension BleConnectionStatePatterns on BleConnectionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BleConnectionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BleConnectionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BleConnectionState value)  $default,){
final _that = this;
switch (_that) {
case _BleConnectionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BleConnectionState value)?  $default,){
final _that = this;
switch (_that) {
case _BleConnectionState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BleConnectionStatus status,  String? deviceId,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BleConnectionState() when $default != null:
return $default(_that.status,_that.deviceId,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BleConnectionStatus status,  String? deviceId,  String? message)  $default,) {final _that = this;
switch (_that) {
case _BleConnectionState():
return $default(_that.status,_that.deviceId,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BleConnectionStatus status,  String? deviceId,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _BleConnectionState() when $default != null:
return $default(_that.status,_that.deviceId,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _BleConnectionState implements BleConnectionState {
  const _BleConnectionState({required this.status, this.deviceId, this.message});
  

@override final  BleConnectionStatus status;
@override final  String? deviceId;
@override final  String? message;

/// Create a copy of BleConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BleConnectionStateCopyWith<_BleConnectionState> get copyWith => __$BleConnectionStateCopyWithImpl<_BleConnectionState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BleConnectionState&&(identical(other.status, status) || other.status == status)&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,deviceId,message);
}

@override
String toString() {
    return 'BleConnectionState(status: $status, deviceId: $deviceId, message: $message)';
}


}

/// @nodoc
abstract mixin class _$BleConnectionStateCopyWith<$Res> implements $BleConnectionStateCopyWith<$Res> {
  factory _$BleConnectionStateCopyWith(_BleConnectionState value, $Res Function(_BleConnectionState) _then) = __$BleConnectionStateCopyWithImpl;
@override @useResult
$Res call({
 BleConnectionStatus status, String? deviceId, String? message
});




}
/// @nodoc
class __$BleConnectionStateCopyWithImpl<$Res>
    implements _$BleConnectionStateCopyWith<$Res> {
  __$BleConnectionStateCopyWithImpl(this._self, this._then);

  final _BleConnectionState _self;
  final $Res Function(_BleConnectionState) _then;

/// Create a copy of BleConnectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? deviceId = freezed,Object? message = freezed,}) {
  return _then(_BleConnectionState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BleConnectionStatus,deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
