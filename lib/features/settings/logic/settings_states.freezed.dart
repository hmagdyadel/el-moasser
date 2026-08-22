// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SettingsStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsStates<$T>()';
}


}

/// @nodoc
class $SettingsStatesCopyWith<T,$Res>  {
$SettingsStatesCopyWith(SettingsStates<T> _, $Res Function(SettingsStates<T>) __);
}


/// Adds pattern-matching-related methods to [SettingsStates].
extension SettingsStatesPatterns<T> on SettingsStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial<T> value)?  initial,TResult Function( LoadingSettingsStates<T> value)?  loading,TResult Function( SuccessSettingsStates<T> value)?  success,TResult Function( ErrorSettingsStates<T> value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case LoadingSettingsStates() when loading != null:
return loading(_that);case SuccessSettingsStates() when success != null:
return success(_that);case ErrorSettingsStates() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial<T> value)  initial,required TResult Function( LoadingSettingsStates<T> value)  loading,required TResult Function( SuccessSettingsStates<T> value)  success,required TResult Function( ErrorSettingsStates<T> value)  error,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case LoadingSettingsStates():
return loading(_that);case SuccessSettingsStates():
return success(_that);case ErrorSettingsStates():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial<T> value)?  initial,TResult? Function( LoadingSettingsStates<T> value)?  loading,TResult? Function( SuccessSettingsStates<T> value)?  success,TResult? Function( ErrorSettingsStates<T> value)?  error,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case LoadingSettingsStates() when loading != null:
return loading(_that);case SuccessSettingsStates() when success != null:
return success(_that);case ErrorSettingsStates() when error != null:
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
return initial();case LoadingSettingsStates() when loading != null:
return loading();case SuccessSettingsStates() when success != null:
return success(_that.data);case ErrorSettingsStates() when error != null:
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
return initial();case LoadingSettingsStates():
return loading();case SuccessSettingsStates():
return success(_that.data);case ErrorSettingsStates():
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
return initial();case LoadingSettingsStates() when loading != null:
return loading();case SuccessSettingsStates() when success != null:
return success(_that.data);case ErrorSettingsStates() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class Initial<T> implements SettingsStates<T> {
  const Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsStates<$T>.initial()';
}


}




/// @nodoc


class LoadingSettingsStates<T> implements SettingsStates<T> {
  const LoadingSettingsStates();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingSettingsStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsStates<$T>.loading()';
}


}




/// @nodoc


class SuccessSettingsStates<T> implements SettingsStates<T> {
  const SuccessSettingsStates(this.data);
  

 final  T data;

/// Create a copy of SettingsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessSettingsStatesCopyWith<T, SuccessSettingsStates<T>> get copyWith => _$SuccessSettingsStatesCopyWithImpl<T, SuccessSettingsStates<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessSettingsStates<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'SettingsStates<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessSettingsStatesCopyWith<T,$Res> implements $SettingsStatesCopyWith<T, $Res> {
  factory $SuccessSettingsStatesCopyWith(SuccessSettingsStates<T> value, $Res Function(SuccessSettingsStates<T>) _then) = _$SuccessSettingsStatesCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessSettingsStatesCopyWithImpl<T,$Res>
    implements $SuccessSettingsStatesCopyWith<T, $Res> {
  _$SuccessSettingsStatesCopyWithImpl(this._self, this._then);

  final SuccessSettingsStates<T> _self;
  final $Res Function(SuccessSettingsStates<T>) _then;

/// Create a copy of SettingsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessSettingsStates<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class ErrorSettingsStates<T> implements SettingsStates<T> {
  const ErrorSettingsStates({required this.message});
  

 final  String message;

/// Create a copy of SettingsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorSettingsStatesCopyWith<T, ErrorSettingsStates<T>> get copyWith => _$ErrorSettingsStatesCopyWithImpl<T, ErrorSettingsStates<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorSettingsStates<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'SettingsStates<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorSettingsStatesCopyWith<T,$Res> implements $SettingsStatesCopyWith<T, $Res> {
  factory $ErrorSettingsStatesCopyWith(ErrorSettingsStates<T> value, $Res Function(ErrorSettingsStates<T>) _then) = _$ErrorSettingsStatesCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorSettingsStatesCopyWithImpl<T,$Res>
    implements $ErrorSettingsStatesCopyWith<T, $Res> {
  _$ErrorSettingsStatesCopyWithImpl(this._self, this._then);

  final ErrorSettingsStates<T> _self;
  final $Res Function(ErrorSettingsStates<T>) _then;

/// Create a copy of SettingsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorSettingsStates<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
