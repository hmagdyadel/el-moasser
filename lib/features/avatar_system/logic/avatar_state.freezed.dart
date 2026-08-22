// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'avatar_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AvatarState<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AvatarState<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AvatarState<$T>()';
}


}

/// @nodoc
class $AvatarStateCopyWith<T,$Res>  {
$AvatarStateCopyWith(AvatarState<T> _, $Res Function(AvatarState<T>) __);
}


/// Adds pattern-matching-related methods to [AvatarState].
extension AvatarStatePatterns<T> on AvatarState<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _InitialAvatarState<T> value)?  initial,TResult Function( LoadingAvatarState<T> value)?  loading,TResult Function( LoadedAvatarState<T> value)?  loaded,TResult Function( SuccessAvatarState<T> value)?  success,TResult Function( ErrorAvatarState<T> value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InitialAvatarState() when initial != null:
return initial(_that);case LoadingAvatarState() when loading != null:
return loading(_that);case LoadedAvatarState() when loaded != null:
return loaded(_that);case SuccessAvatarState() when success != null:
return success(_that);case ErrorAvatarState() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _InitialAvatarState<T> value)  initial,required TResult Function( LoadingAvatarState<T> value)  loading,required TResult Function( LoadedAvatarState<T> value)  loaded,required TResult Function( SuccessAvatarState<T> value)  success,required TResult Function( ErrorAvatarState<T> value)  error,}){
final _that = this;
switch (_that) {
case _InitialAvatarState():
return initial(_that);case LoadingAvatarState():
return loading(_that);case LoadedAvatarState():
return loaded(_that);case SuccessAvatarState():
return success(_that);case ErrorAvatarState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _InitialAvatarState<T> value)?  initial,TResult? Function( LoadingAvatarState<T> value)?  loading,TResult? Function( LoadedAvatarState<T> value)?  loaded,TResult? Function( SuccessAvatarState<T> value)?  success,TResult? Function( ErrorAvatarState<T> value)?  error,}){
final _that = this;
switch (_that) {
case _InitialAvatarState() when initial != null:
return initial(_that);case LoadingAvatarState() when loading != null:
return loading(_that);case LoadedAvatarState() when loaded != null:
return loaded(_that);case SuccessAvatarState() when success != null:
return success(_that);case ErrorAvatarState() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  loaded,TResult Function( T data)?  success,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InitialAvatarState() when initial != null:
return initial();case LoadingAvatarState() when loading != null:
return loading();case LoadedAvatarState() when loaded != null:
return loaded();case SuccessAvatarState() when success != null:
return success(_that.data);case ErrorAvatarState() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  loaded,required TResult Function( T data)  success,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _InitialAvatarState():
return initial();case LoadingAvatarState():
return loading();case LoadedAvatarState():
return loaded();case SuccessAvatarState():
return success(_that.data);case ErrorAvatarState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  loaded,TResult? Function( T data)?  success,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _InitialAvatarState() when initial != null:
return initial();case LoadingAvatarState() when loading != null:
return loading();case LoadedAvatarState() when loaded != null:
return loaded();case SuccessAvatarState() when success != null:
return success(_that.data);case ErrorAvatarState() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _InitialAvatarState<T> implements AvatarState<T> {
  const _InitialAvatarState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InitialAvatarState<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AvatarState<$T>.initial()';
}


}




/// @nodoc


class LoadingAvatarState<T> implements AvatarState<T> {
  const LoadingAvatarState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingAvatarState<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AvatarState<$T>.loading()';
}


}




/// @nodoc


class LoadedAvatarState<T> implements AvatarState<T> {
  const LoadedAvatarState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadedAvatarState<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AvatarState<$T>.loaded()';
}


}




/// @nodoc


class SuccessAvatarState<T> implements AvatarState<T> {
  const SuccessAvatarState(this.data);
  

 final  T data;

/// Create a copy of AvatarState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessAvatarStateCopyWith<T, SuccessAvatarState<T>> get copyWith => _$SuccessAvatarStateCopyWithImpl<T, SuccessAvatarState<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessAvatarState<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'AvatarState<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessAvatarStateCopyWith<T,$Res> implements $AvatarStateCopyWith<T, $Res> {
  factory $SuccessAvatarStateCopyWith(SuccessAvatarState<T> value, $Res Function(SuccessAvatarState<T>) _then) = _$SuccessAvatarStateCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessAvatarStateCopyWithImpl<T,$Res>
    implements $SuccessAvatarStateCopyWith<T, $Res> {
  _$SuccessAvatarStateCopyWithImpl(this._self, this._then);

  final SuccessAvatarState<T> _self;
  final $Res Function(SuccessAvatarState<T>) _then;

/// Create a copy of AvatarState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessAvatarState<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class ErrorAvatarState<T> implements AvatarState<T> {
  const ErrorAvatarState({required this.message});
  

 final  String message;

/// Create a copy of AvatarState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorAvatarStateCopyWith<T, ErrorAvatarState<T>> get copyWith => _$ErrorAvatarStateCopyWithImpl<T, ErrorAvatarState<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorAvatarState<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AvatarState<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorAvatarStateCopyWith<T,$Res> implements $AvatarStateCopyWith<T, $Res> {
  factory $ErrorAvatarStateCopyWith(ErrorAvatarState<T> value, $Res Function(ErrorAvatarState<T>) _then) = _$ErrorAvatarStateCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorAvatarStateCopyWithImpl<T,$Res>
    implements $ErrorAvatarStateCopyWith<T, $Res> {
  _$ErrorAvatarStateCopyWithImpl(this._self, this._then);

  final ErrorAvatarState<T> _self;
  final $Res Function(ErrorAvatarState<T>) _then;

/// Create a copy of AvatarState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorAvatarState<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
