// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ble_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BleMeshState {

 int get peerCount; bool get broadcasting; List<String> get messages;
/// Create a copy of BleMeshState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BleMeshStateCopyWith<BleMeshState> get copyWith => _$BleMeshStateCopyWithImpl<BleMeshState>(this as BleMeshState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BleMeshState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BleMeshState&&(identical(other.peerCount, _this.peerCount) || other.peerCount == _this.peerCount)&&(identical(other.broadcasting, _this.broadcasting) || other.broadcasting == _this.broadcasting)&&const DeepCollectionEquality().equals(other.messages, _this.messages));
}


@override
int get hashCode {
  final _this = this as BleMeshState;
  return Object.hash(runtimeType,_this.peerCount,_this.broadcasting,const DeepCollectionEquality().hash(_this.messages));
}

@override
String toString() {
  final _this = this as BleMeshState;
  return 'BleMeshState(peerCount: ${_this.peerCount}, broadcasting: ${_this.broadcasting}, messages: ${_this.messages})';
}


}

/// @nodoc
abstract mixin class $BleMeshStateCopyWith<$Res>  {
  factory $BleMeshStateCopyWith(BleMeshState value, $Res Function(BleMeshState) _then) = _$BleMeshStateCopyWithImpl;
@useResult
$Res call({
 int peerCount, bool broadcasting, List<String> messages
});




}
/// @nodoc
class _$BleMeshStateCopyWithImpl<$Res>
    implements $BleMeshStateCopyWith<$Res> {
  _$BleMeshStateCopyWithImpl(this._self, this._then);

  final BleMeshState _self;
  final $Res Function(BleMeshState) _then;

/// Create a copy of BleMeshState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? peerCount = null,Object? broadcasting = null,Object? messages = null,}) {
  return _then(_self.copyWith(
peerCount: null == peerCount ? _self.peerCount : peerCount // ignore: cast_nullable_to_non_nullable
as int,broadcasting: null == broadcasting ? _self.broadcasting : broadcasting // ignore: cast_nullable_to_non_nullable
as bool,messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [BleMeshState].
extension BleMeshStatePatterns on BleMeshState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BleMeshDisabled value)?  disabled,TResult Function( BleMeshScanning value)?  scanning,TResult Function( BleMeshAdvertising value)?  advertising,TResult Function( BleMeshActive value)?  active,TResult Function( BleMeshError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BleMeshDisabled() when disabled != null:
return disabled(_that);case BleMeshScanning() when scanning != null:
return scanning(_that);case BleMeshAdvertising() when advertising != null:
return advertising(_that);case BleMeshActive() when active != null:
return active(_that);case BleMeshError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BleMeshDisabled value)  disabled,required TResult Function( BleMeshScanning value)  scanning,required TResult Function( BleMeshAdvertising value)  advertising,required TResult Function( BleMeshActive value)  active,required TResult Function( BleMeshError value)  error,}){
final _that = this;
switch (_that) {
case BleMeshDisabled():
return disabled(_that);case BleMeshScanning():
return scanning(_that);case BleMeshAdvertising():
return advertising(_that);case BleMeshActive():
return active(_that);case BleMeshError():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BleMeshDisabled value)?  disabled,TResult? Function( BleMeshScanning value)?  scanning,TResult? Function( BleMeshAdvertising value)?  advertising,TResult? Function( BleMeshActive value)?  active,TResult? Function( BleMeshError value)?  error,}){
final _that = this;
switch (_that) {
case BleMeshDisabled() when disabled != null:
return disabled(_that);case BleMeshScanning() when scanning != null:
return scanning(_that);case BleMeshAdvertising() when advertising != null:
return advertising(_that);case BleMeshActive() when active != null:
return active(_that);case BleMeshError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int peerCount,  bool broadcasting,  List<String> messages)?  disabled,TResult Function( int peerCount,  bool broadcasting,  List<String> messages)?  scanning,TResult Function( int peerCount,  bool broadcasting,  List<String> messages)?  advertising,TResult Function( int peerCount,  bool broadcasting,  List<String> messages)?  active,TResult Function( String message,  int peerCount,  bool broadcasting,  List<String> messages)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BleMeshDisabled() when disabled != null:
return disabled(_that.peerCount,_that.broadcasting,_that.messages);case BleMeshScanning() when scanning != null:
return scanning(_that.peerCount,_that.broadcasting,_that.messages);case BleMeshAdvertising() when advertising != null:
return advertising(_that.peerCount,_that.broadcasting,_that.messages);case BleMeshActive() when active != null:
return active(_that.peerCount,_that.broadcasting,_that.messages);case BleMeshError() when error != null:
return error(_that.message,_that.peerCount,_that.broadcasting,_that.messages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int peerCount,  bool broadcasting,  List<String> messages)  disabled,required TResult Function( int peerCount,  bool broadcasting,  List<String> messages)  scanning,required TResult Function( int peerCount,  bool broadcasting,  List<String> messages)  advertising,required TResult Function( int peerCount,  bool broadcasting,  List<String> messages)  active,required TResult Function( String message,  int peerCount,  bool broadcasting,  List<String> messages)  error,}) {final _that = this;
switch (_that) {
case BleMeshDisabled():
return disabled(_that.peerCount,_that.broadcasting,_that.messages);case BleMeshScanning():
return scanning(_that.peerCount,_that.broadcasting,_that.messages);case BleMeshAdvertising():
return advertising(_that.peerCount,_that.broadcasting,_that.messages);case BleMeshActive():
return active(_that.peerCount,_that.broadcasting,_that.messages);case BleMeshError():
return error(_that.message,_that.peerCount,_that.broadcasting,_that.messages);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int peerCount,  bool broadcasting,  List<String> messages)?  disabled,TResult? Function( int peerCount,  bool broadcasting,  List<String> messages)?  scanning,TResult? Function( int peerCount,  bool broadcasting,  List<String> messages)?  advertising,TResult? Function( int peerCount,  bool broadcasting,  List<String> messages)?  active,TResult? Function( String message,  int peerCount,  bool broadcasting,  List<String> messages)?  error,}) {final _that = this;
switch (_that) {
case BleMeshDisabled() when disabled != null:
return disabled(_that.peerCount,_that.broadcasting,_that.messages);case BleMeshScanning() when scanning != null:
return scanning(_that.peerCount,_that.broadcasting,_that.messages);case BleMeshAdvertising() when advertising != null:
return advertising(_that.peerCount,_that.broadcasting,_that.messages);case BleMeshActive() when active != null:
return active(_that.peerCount,_that.broadcasting,_that.messages);case BleMeshError() when error != null:
return error(_that.message,_that.peerCount,_that.broadcasting,_that.messages);case _:
  return null;

}
}

}

/// @nodoc


class BleMeshDisabled implements BleMeshState {
  const BleMeshDisabled({this.peerCount = 0, this.broadcasting = false,  List<String> messages = const <String>[]}): _messages = messages;
  

@override@JsonKey() final  int peerCount;
@override@JsonKey() final  bool broadcasting;
 final  List<String> _messages;
@override@JsonKey() List<String> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}


/// Create a copy of BleMeshState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BleMeshDisabledCopyWith<BleMeshDisabled> get copyWith => _$BleMeshDisabledCopyWithImpl<BleMeshDisabled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BleMeshDisabled&&(identical(other.peerCount, peerCount) || other.peerCount == peerCount)&&(identical(other.broadcasting, broadcasting) || other.broadcasting == broadcasting)&&const DeepCollectionEquality().equals(other.messages, _messages));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerCount,broadcasting,const DeepCollectionEquality().hash(_messages));
}

@override
String toString() {
    return 'BleMeshState.disabled(peerCount: $peerCount, broadcasting: $broadcasting, messages: $messages)';
}


}

/// @nodoc
abstract mixin class $BleMeshDisabledCopyWith<$Res> implements $BleMeshStateCopyWith<$Res> {
  factory $BleMeshDisabledCopyWith(BleMeshDisabled value, $Res Function(BleMeshDisabled) _then) = _$BleMeshDisabledCopyWithImpl;
@override @useResult
$Res call({
 int peerCount, bool broadcasting, List<String> messages
});




}
/// @nodoc
class _$BleMeshDisabledCopyWithImpl<$Res>
    implements $BleMeshDisabledCopyWith<$Res> {
  _$BleMeshDisabledCopyWithImpl(this._self, this._then);

  final BleMeshDisabled _self;
  final $Res Function(BleMeshDisabled) _then;

/// Create a copy of BleMeshState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? peerCount = null,Object? broadcasting = null,Object? messages = null,}) {
  return _then(BleMeshDisabled(
peerCount: null == peerCount ? _self.peerCount : peerCount // ignore: cast_nullable_to_non_nullable
as int,broadcasting: null == broadcasting ? _self.broadcasting : broadcasting // ignore: cast_nullable_to_non_nullable
as bool,messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class BleMeshScanning implements BleMeshState {
  const BleMeshScanning({this.peerCount = 0, this.broadcasting = false,  List<String> messages = const <String>[]}): _messages = messages;
  

@override@JsonKey() final  int peerCount;
@override@JsonKey() final  bool broadcasting;
 final  List<String> _messages;
@override@JsonKey() List<String> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}


/// Create a copy of BleMeshState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BleMeshScanningCopyWith<BleMeshScanning> get copyWith => _$BleMeshScanningCopyWithImpl<BleMeshScanning>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BleMeshScanning&&(identical(other.peerCount, peerCount) || other.peerCount == peerCount)&&(identical(other.broadcasting, broadcasting) || other.broadcasting == broadcasting)&&const DeepCollectionEquality().equals(other.messages, _messages));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerCount,broadcasting,const DeepCollectionEquality().hash(_messages));
}

@override
String toString() {
    return 'BleMeshState.scanning(peerCount: $peerCount, broadcasting: $broadcasting, messages: $messages)';
}


}

/// @nodoc
abstract mixin class $BleMeshScanningCopyWith<$Res> implements $BleMeshStateCopyWith<$Res> {
  factory $BleMeshScanningCopyWith(BleMeshScanning value, $Res Function(BleMeshScanning) _then) = _$BleMeshScanningCopyWithImpl;
@override @useResult
$Res call({
 int peerCount, bool broadcasting, List<String> messages
});




}
/// @nodoc
class _$BleMeshScanningCopyWithImpl<$Res>
    implements $BleMeshScanningCopyWith<$Res> {
  _$BleMeshScanningCopyWithImpl(this._self, this._then);

  final BleMeshScanning _self;
  final $Res Function(BleMeshScanning) _then;

/// Create a copy of BleMeshState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? peerCount = null,Object? broadcasting = null,Object? messages = null,}) {
  return _then(BleMeshScanning(
peerCount: null == peerCount ? _self.peerCount : peerCount // ignore: cast_nullable_to_non_nullable
as int,broadcasting: null == broadcasting ? _self.broadcasting : broadcasting // ignore: cast_nullable_to_non_nullable
as bool,messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class BleMeshAdvertising implements BleMeshState {
  const BleMeshAdvertising({this.peerCount = 0, this.broadcasting = true,  List<String> messages = const <String>[]}): _messages = messages;
  

@override@JsonKey() final  int peerCount;
@override@JsonKey() final  bool broadcasting;
 final  List<String> _messages;
@override@JsonKey() List<String> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}


/// Create a copy of BleMeshState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BleMeshAdvertisingCopyWith<BleMeshAdvertising> get copyWith => _$BleMeshAdvertisingCopyWithImpl<BleMeshAdvertising>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BleMeshAdvertising&&(identical(other.peerCount, peerCount) || other.peerCount == peerCount)&&(identical(other.broadcasting, broadcasting) || other.broadcasting == broadcasting)&&const DeepCollectionEquality().equals(other.messages, _messages));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerCount,broadcasting,const DeepCollectionEquality().hash(_messages));
}

@override
String toString() {
    return 'BleMeshState.advertising(peerCount: $peerCount, broadcasting: $broadcasting, messages: $messages)';
}


}

/// @nodoc
abstract mixin class $BleMeshAdvertisingCopyWith<$Res> implements $BleMeshStateCopyWith<$Res> {
  factory $BleMeshAdvertisingCopyWith(BleMeshAdvertising value, $Res Function(BleMeshAdvertising) _then) = _$BleMeshAdvertisingCopyWithImpl;
@override @useResult
$Res call({
 int peerCount, bool broadcasting, List<String> messages
});




}
/// @nodoc
class _$BleMeshAdvertisingCopyWithImpl<$Res>
    implements $BleMeshAdvertisingCopyWith<$Res> {
  _$BleMeshAdvertisingCopyWithImpl(this._self, this._then);

  final BleMeshAdvertising _self;
  final $Res Function(BleMeshAdvertising) _then;

/// Create a copy of BleMeshState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? peerCount = null,Object? broadcasting = null,Object? messages = null,}) {
  return _then(BleMeshAdvertising(
peerCount: null == peerCount ? _self.peerCount : peerCount // ignore: cast_nullable_to_non_nullable
as int,broadcasting: null == broadcasting ? _self.broadcasting : broadcasting // ignore: cast_nullable_to_non_nullable
as bool,messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class BleMeshActive implements BleMeshState {
  const BleMeshActive({this.peerCount = 0, this.broadcasting = false,  List<String> messages = const <String>[]}): _messages = messages;
  

@override@JsonKey() final  int peerCount;
@override@JsonKey() final  bool broadcasting;
 final  List<String> _messages;
@override@JsonKey() List<String> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}


/// Create a copy of BleMeshState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BleMeshActiveCopyWith<BleMeshActive> get copyWith => _$BleMeshActiveCopyWithImpl<BleMeshActive>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BleMeshActive&&(identical(other.peerCount, peerCount) || other.peerCount == peerCount)&&(identical(other.broadcasting, broadcasting) || other.broadcasting == broadcasting)&&const DeepCollectionEquality().equals(other.messages, _messages));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerCount,broadcasting,const DeepCollectionEquality().hash(_messages));
}

@override
String toString() {
    return 'BleMeshState.active(peerCount: $peerCount, broadcasting: $broadcasting, messages: $messages)';
}


}

/// @nodoc
abstract mixin class $BleMeshActiveCopyWith<$Res> implements $BleMeshStateCopyWith<$Res> {
  factory $BleMeshActiveCopyWith(BleMeshActive value, $Res Function(BleMeshActive) _then) = _$BleMeshActiveCopyWithImpl;
@override @useResult
$Res call({
 int peerCount, bool broadcasting, List<String> messages
});




}
/// @nodoc
class _$BleMeshActiveCopyWithImpl<$Res>
    implements $BleMeshActiveCopyWith<$Res> {
  _$BleMeshActiveCopyWithImpl(this._self, this._then);

  final BleMeshActive _self;
  final $Res Function(BleMeshActive) _then;

/// Create a copy of BleMeshState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? peerCount = null,Object? broadcasting = null,Object? messages = null,}) {
  return _then(BleMeshActive(
peerCount: null == peerCount ? _self.peerCount : peerCount // ignore: cast_nullable_to_non_nullable
as int,broadcasting: null == broadcasting ? _self.broadcasting : broadcasting // ignore: cast_nullable_to_non_nullable
as bool,messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class BleMeshError implements BleMeshState {
  const BleMeshError(this.message, {this.peerCount = 0, this.broadcasting = false,  List<String> messages = const <String>[]}): _messages = messages;
  

 final  String message;
@override@JsonKey() final  int peerCount;
@override@JsonKey() final  bool broadcasting;
 final  List<String> _messages;
@override@JsonKey() List<String> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}


/// Create a copy of BleMeshState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BleMeshErrorCopyWith<BleMeshError> get copyWith => _$BleMeshErrorCopyWithImpl<BleMeshError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BleMeshError&&(identical(other.message, message) || other.message == message)&&(identical(other.peerCount, peerCount) || other.peerCount == peerCount)&&(identical(other.broadcasting, broadcasting) || other.broadcasting == broadcasting)&&const DeepCollectionEquality().equals(other.messages, _messages));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message,peerCount,broadcasting,const DeepCollectionEquality().hash(_messages));
}

@override
String toString() {
    return 'BleMeshState.error(message: $message, peerCount: $peerCount, broadcasting: $broadcasting, messages: $messages)';
}


}

/// @nodoc
abstract mixin class $BleMeshErrorCopyWith<$Res> implements $BleMeshStateCopyWith<$Res> {
  factory $BleMeshErrorCopyWith(BleMeshError value, $Res Function(BleMeshError) _then) = _$BleMeshErrorCopyWithImpl;
@override @useResult
$Res call({
 String message, int peerCount, bool broadcasting, List<String> messages
});




}
/// @nodoc
class _$BleMeshErrorCopyWithImpl<$Res>
    implements $BleMeshErrorCopyWith<$Res> {
  _$BleMeshErrorCopyWithImpl(this._self, this._then);

  final BleMeshError _self;
  final $Res Function(BleMeshError) _then;

/// Create a copy of BleMeshState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? peerCount = null,Object? broadcasting = null,Object? messages = null,}) {
  return _then(BleMeshError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,peerCount: null == peerCount ? _self.peerCount : peerCount // ignore: cast_nullable_to_non_nullable
as int,broadcasting: null == broadcasting ? _self.broadcasting : broadcasting // ignore: cast_nullable_to_non_nullable
as bool,messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
