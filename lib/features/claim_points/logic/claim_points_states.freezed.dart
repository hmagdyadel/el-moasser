// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'claim_points_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ClaimPointsStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClaimPointsStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ClaimPointsStates<$T>()';
}


}

/// @nodoc
class $ClaimPointsStatesCopyWith<T,$Res>  {
$ClaimPointsStatesCopyWith(ClaimPointsStates<T> _, $Res Function(ClaimPointsStates<T>) __);
}


/// Adds pattern-matching-related methods to [ClaimPointsStates].
extension ClaimPointsStatesPatterns<T> on ClaimPointsStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial<T> value)?  initial,TResult Function( LoadingClaimPointsStates<T> value)?  loading,TResult Function( SuccessClaimPointsStates<T> value)?  success,TResult Function( ErrorClaimPointsStates<T> value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case LoadingClaimPointsStates() when loading != null:
return loading(_that);case SuccessClaimPointsStates() when success != null:
return success(_that);case ErrorClaimPointsStates() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial<T> value)  initial,required TResult Function( LoadingClaimPointsStates<T> value)  loading,required TResult Function( SuccessClaimPointsStates<T> value)  success,required TResult Function( ErrorClaimPointsStates<T> value)  error,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case LoadingClaimPointsStates():
return loading(_that);case SuccessClaimPointsStates():
return success(_that);case ErrorClaimPointsStates():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial<T> value)?  initial,TResult? Function( LoadingClaimPointsStates<T> value)?  loading,TResult? Function( SuccessClaimPointsStates<T> value)?  success,TResult? Function( ErrorClaimPointsStates<T> value)?  error,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case LoadingClaimPointsStates() when loading != null:
return loading(_that);case SuccessClaimPointsStates() when success != null:
return success(_that);case ErrorClaimPointsStates() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( T data)?  success,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case LoadingClaimPointsStates() when loading != null:
return loading();case SuccessClaimPointsStates() when success != null:
return success(_that.data);case ErrorClaimPointsStates() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( T data)  success,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case Initial():
return initial();case LoadingClaimPointsStates():
return loading();case SuccessClaimPointsStates():
return success(_that.data);case ErrorClaimPointsStates():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( T data)?  success,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case LoadingClaimPointsStates() when loading != null:
return loading();case SuccessClaimPointsStates() when success != null:
return success(_that.data);case ErrorClaimPointsStates() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class Initial<T> implements ClaimPointsStates<T> {
  const Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ClaimPointsStates<$T>.initial()';
}


}




/// @nodoc


class LoadingClaimPointsStates<T> implements ClaimPointsStates<T> {
  const LoadingClaimPointsStates();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingClaimPointsStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ClaimPointsStates<$T>.loading()';
}


}




/// @nodoc


class SuccessClaimPointsStates<T> implements ClaimPointsStates<T> {
  const SuccessClaimPointsStates(this.data);
  

 final  T data;

/// Create a copy of ClaimPointsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessClaimPointsStatesCopyWith<T, SuccessClaimPointsStates<T>> get copyWith => _$SuccessClaimPointsStatesCopyWithImpl<T, SuccessClaimPointsStates<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessClaimPointsStates<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'ClaimPointsStates<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessClaimPointsStatesCopyWith<T,$Res> implements $ClaimPointsStatesCopyWith<T, $Res> {
  factory $SuccessClaimPointsStatesCopyWith(SuccessClaimPointsStates<T> value, $Res Function(SuccessClaimPointsStates<T>) _then) = _$SuccessClaimPointsStatesCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessClaimPointsStatesCopyWithImpl<T,$Res>
    implements $SuccessClaimPointsStatesCopyWith<T, $Res> {
  _$SuccessClaimPointsStatesCopyWithImpl(this._self, this._then);

  final SuccessClaimPointsStates<T> _self;
  final $Res Function(SuccessClaimPointsStates<T>) _then;

/// Create a copy of ClaimPointsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessClaimPointsStates<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class ErrorClaimPointsStates<T> implements ClaimPointsStates<T> {
  const ErrorClaimPointsStates({required this.message});
  

 final  String message;

/// Create a copy of ClaimPointsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorClaimPointsStatesCopyWith<T, ErrorClaimPointsStates<T>> get copyWith => _$ErrorClaimPointsStatesCopyWithImpl<T, ErrorClaimPointsStates<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorClaimPointsStates<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ClaimPointsStates<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorClaimPointsStatesCopyWith<T,$Res> implements $ClaimPointsStatesCopyWith<T, $Res> {
  factory $ErrorClaimPointsStatesCopyWith(ErrorClaimPointsStates<T> value, $Res Function(ErrorClaimPointsStates<T>) _then) = _$ErrorClaimPointsStatesCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorClaimPointsStatesCopyWithImpl<T,$Res>
    implements $ErrorClaimPointsStatesCopyWith<T, $Res> {
  _$ErrorClaimPointsStatesCopyWithImpl(this._self, this._then);

  final ErrorClaimPointsStates<T> _self;
  final $Res Function(ErrorClaimPointsStates<T>) _then;

/// Create a copy of ClaimPointsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorClaimPointsStates<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
