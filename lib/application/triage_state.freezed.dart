// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'triage_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TriageState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TriageState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TriageState()';
}


}

/// @nodoc
class $TriageStateCopyWith<$Res>  {
$TriageStateCopyWith(TriageState _, $Res Function(TriageState) __);
}


/// Adds pattern-matching-related methods to [TriageState].
extension TriageStatePatterns on TriageState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TriageInitial value)?  initial,TResult Function( TriageAnalyzing value)?  analyzing,TResult Function( TriageToolCalling value)?  toolCalling,TResult Function( TriageCompleted value)?  completed,TResult Function( TriageError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TriageInitial() when initial != null:
return initial(_that);case TriageAnalyzing() when analyzing != null:
return analyzing(_that);case TriageToolCalling() when toolCalling != null:
return toolCalling(_that);case TriageCompleted() when completed != null:
return completed(_that);case TriageError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TriageInitial value)  initial,required TResult Function( TriageAnalyzing value)  analyzing,required TResult Function( TriageToolCalling value)  toolCalling,required TResult Function( TriageCompleted value)  completed,required TResult Function( TriageError value)  error,}){
final _that = this;
switch (_that) {
case TriageInitial():
return initial(_that);case TriageAnalyzing():
return analyzing(_that);case TriageToolCalling():
return toolCalling(_that);case TriageCompleted():
return completed(_that);case TriageError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TriageInitial value)?  initial,TResult? Function( TriageAnalyzing value)?  analyzing,TResult? Function( TriageToolCalling value)?  toolCalling,TResult? Function( TriageCompleted value)?  completed,TResult? Function( TriageError value)?  error,}){
final _that = this;
switch (_that) {
case TriageInitial() when initial != null:
return initial(_that);case TriageAnalyzing() when analyzing != null:
return analyzing(_that);case TriageToolCalling() when toolCalling != null:
return toolCalling(_that);case TriageCompleted() when completed != null:
return completed(_that);case TriageError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  analyzing,TResult Function( String toolName)?  toolCalling,TResult Function( TriageReport report)?  completed,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TriageInitial() when initial != null:
return initial();case TriageAnalyzing() when analyzing != null:
return analyzing();case TriageToolCalling() when toolCalling != null:
return toolCalling(_that.toolName);case TriageCompleted() when completed != null:
return completed(_that.report);case TriageError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  analyzing,required TResult Function( String toolName)  toolCalling,required TResult Function( TriageReport report)  completed,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case TriageInitial():
return initial();case TriageAnalyzing():
return analyzing();case TriageToolCalling():
return toolCalling(_that.toolName);case TriageCompleted():
return completed(_that.report);case TriageError():
return error(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  analyzing,TResult? Function( String toolName)?  toolCalling,TResult? Function( TriageReport report)?  completed,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case TriageInitial() when initial != null:
return initial();case TriageAnalyzing() when analyzing != null:
return analyzing();case TriageToolCalling() when toolCalling != null:
return toolCalling(_that.toolName);case TriageCompleted() when completed != null:
return completed(_that.report);case TriageError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class TriageInitial implements TriageState {
  const TriageInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TriageInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TriageState.initial()';
}


}




/// @nodoc


class TriageAnalyzing implements TriageState {
  const TriageAnalyzing();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TriageAnalyzing);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TriageState.analyzing()';
}


}




/// @nodoc


class TriageToolCalling implements TriageState {
  const TriageToolCalling(this.toolName);
  

 final  String toolName;

/// Create a copy of TriageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TriageToolCallingCopyWith<TriageToolCalling> get copyWith => _$TriageToolCallingCopyWithImpl<TriageToolCalling>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TriageToolCalling&&(identical(other.toolName, toolName) || other.toolName == toolName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,toolName);
}

@override
String toString() {
    return 'TriageState.toolCalling(toolName: $toolName)';
}


}

/// @nodoc
abstract mixin class $TriageToolCallingCopyWith<$Res> implements $TriageStateCopyWith<$Res> {
  factory $TriageToolCallingCopyWith(TriageToolCalling value, $Res Function(TriageToolCalling) _then) = _$TriageToolCallingCopyWithImpl;
@useResult
$Res call({
 String toolName
});




}
/// @nodoc
class _$TriageToolCallingCopyWithImpl<$Res>
    implements $TriageToolCallingCopyWith<$Res> {
  _$TriageToolCallingCopyWithImpl(this._self, this._then);

  final TriageToolCalling _self;
  final $Res Function(TriageToolCalling) _then;

/// Create a copy of TriageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? toolName = null,}) {
  return _then(TriageToolCalling(
null == toolName ? _self.toolName : toolName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class TriageCompleted implements TriageState {
  const TriageCompleted(this.report);
  

 final  TriageReport report;

/// Create a copy of TriageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TriageCompletedCopyWith<TriageCompleted> get copyWith => _$TriageCompletedCopyWithImpl<TriageCompleted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TriageCompleted&&(identical(other.report, report) || other.report == report));
}


@override
int get hashCode {
    return Object.hash(runtimeType,report);
}

@override
String toString() {
    return 'TriageState.completed(report: $report)';
}


}

/// @nodoc
abstract mixin class $TriageCompletedCopyWith<$Res> implements $TriageStateCopyWith<$Res> {
  factory $TriageCompletedCopyWith(TriageCompleted value, $Res Function(TriageCompleted) _then) = _$TriageCompletedCopyWithImpl;
@useResult
$Res call({
 TriageReport report
});


$TriageReportCopyWith<$Res> get report;

}
/// @nodoc
class _$TriageCompletedCopyWithImpl<$Res>
    implements $TriageCompletedCopyWith<$Res> {
  _$TriageCompletedCopyWithImpl(this._self, this._then);

  final TriageCompleted _self;
  final $Res Function(TriageCompleted) _then;

/// Create a copy of TriageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? report = null,}) {
  return _then(TriageCompleted(
null == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as TriageReport,
  ));
}

/// Create a copy of TriageState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TriageReportCopyWith<$Res> get report {
  
  return $TriageReportCopyWith<$Res>(_self.report, (value) {
    return _then(_self.copyWith(report: value));
  });
}
}

/// @nodoc


class TriageError implements TriageState {
  const TriageError(this.message);
  

 final  String message;

/// Create a copy of TriageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TriageErrorCopyWith<TriageError> get copyWith => _$TriageErrorCopyWithImpl<TriageError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TriageError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'TriageState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $TriageErrorCopyWith<$Res> implements $TriageStateCopyWith<$Res> {
  factory $TriageErrorCopyWith(TriageError value, $Res Function(TriageError) _then) = _$TriageErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$TriageErrorCopyWithImpl<$Res>
    implements $TriageErrorCopyWith<$Res> {
  _$TriageErrorCopyWithImpl(this._self, this._then);

  final TriageError _self;
  final $Res Function(TriageError) _then;

/// Create a copy of TriageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(TriageError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
