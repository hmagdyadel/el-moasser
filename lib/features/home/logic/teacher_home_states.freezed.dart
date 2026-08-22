// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teacher_home_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TeacherHomeStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeacherHomeStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeacherHomeStates<$T>()';
}


}

/// @nodoc
class $TeacherHomeStatesCopyWith<T,$Res>  {
$TeacherHomeStatesCopyWith(TeacherHomeStates<T> _, $Res Function(TeacherHomeStates<T>) __);
}


/// Adds pattern-matching-related methods to [TeacherHomeStates].
extension TeacherHomeStatesPatterns<T> on TeacherHomeStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TeacherHomeInitial<T> value)?  initial,TResult Function( TeacherHomeLoading<T> value)?  loading,TResult Function( TeacherHomeSuccess<T> value)?  success,TResult Function( TeacherHomeError<T> value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TeacherHomeInitial() when initial != null:
return initial(_that);case TeacherHomeLoading() when loading != null:
return loading(_that);case TeacherHomeSuccess() when success != null:
return success(_that);case TeacherHomeError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TeacherHomeInitial<T> value)  initial,required TResult Function( TeacherHomeLoading<T> value)  loading,required TResult Function( TeacherHomeSuccess<T> value)  success,required TResult Function( TeacherHomeError<T> value)  error,}){
final _that = this;
switch (_that) {
case TeacherHomeInitial():
return initial(_that);case TeacherHomeLoading():
return loading(_that);case TeacherHomeSuccess():
return success(_that);case TeacherHomeError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TeacherHomeInitial<T> value)?  initial,TResult? Function( TeacherHomeLoading<T> value)?  loading,TResult? Function( TeacherHomeSuccess<T> value)?  success,TResult? Function( TeacherHomeError<T> value)?  error,}){
final _that = this;
switch (_that) {
case TeacherHomeInitial() when initial != null:
return initial(_that);case TeacherHomeLoading() when loading != null:
return loading(_that);case TeacherHomeSuccess() when success != null:
return success(_that);case TeacherHomeError() when error != null:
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
case TeacherHomeInitial() when initial != null:
return initial();case TeacherHomeLoading() when loading != null:
return loading();case TeacherHomeSuccess() when success != null:
return success(_that.data);case TeacherHomeError() when error != null:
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
case TeacherHomeInitial():
return initial();case TeacherHomeLoading():
return loading();case TeacherHomeSuccess():
return success(_that.data);case TeacherHomeError():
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
case TeacherHomeInitial() when initial != null:
return initial();case TeacherHomeLoading() when loading != null:
return loading();case TeacherHomeSuccess() when success != null:
return success(_that.data);case TeacherHomeError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class TeacherHomeInitial<T> implements TeacherHomeStates<T> {
  const TeacherHomeInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeacherHomeInitial<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeacherHomeStates<$T>.initial()';
}


}




/// @nodoc


class TeacherHomeLoading<T> implements TeacherHomeStates<T> {
  const TeacherHomeLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeacherHomeLoading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeacherHomeStates<$T>.loading()';
}


}




/// @nodoc


class TeacherHomeSuccess<T> implements TeacherHomeStates<T> {
  const TeacherHomeSuccess(this.data);
  

 final  T data;

/// Create a copy of TeacherHomeStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeacherHomeSuccessCopyWith<T, TeacherHomeSuccess<T>> get copyWith => _$TeacherHomeSuccessCopyWithImpl<T, TeacherHomeSuccess<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeacherHomeSuccess<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'TeacherHomeStates<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $TeacherHomeSuccessCopyWith<T,$Res> implements $TeacherHomeStatesCopyWith<T, $Res> {
  factory $TeacherHomeSuccessCopyWith(TeacherHomeSuccess<T> value, $Res Function(TeacherHomeSuccess<T>) _then) = _$TeacherHomeSuccessCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$TeacherHomeSuccessCopyWithImpl<T,$Res>
    implements $TeacherHomeSuccessCopyWith<T, $Res> {
  _$TeacherHomeSuccessCopyWithImpl(this._self, this._then);

  final TeacherHomeSuccess<T> _self;
  final $Res Function(TeacherHomeSuccess<T>) _then;

/// Create a copy of TeacherHomeStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(TeacherHomeSuccess<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class TeacherHomeError<T> implements TeacherHomeStates<T> {
  const TeacherHomeError(this.message);
  

 final  String message;

/// Create a copy of TeacherHomeStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeacherHomeErrorCopyWith<T, TeacherHomeError<T>> get copyWith => _$TeacherHomeErrorCopyWithImpl<T, TeacherHomeError<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeacherHomeError<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'TeacherHomeStates<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $TeacherHomeErrorCopyWith<T,$Res> implements $TeacherHomeStatesCopyWith<T, $Res> {
  factory $TeacherHomeErrorCopyWith(TeacherHomeError<T> value, $Res Function(TeacherHomeError<T>) _then) = _$TeacherHomeErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$TeacherHomeErrorCopyWithImpl<T,$Res>
    implements $TeacherHomeErrorCopyWith<T, $Res> {
  _$TeacherHomeErrorCopyWithImpl(this._self, this._then);

  final TeacherHomeError<T> _self;
  final $Res Function(TeacherHomeError<T>) _then;

/// Create a copy of TeacherHomeStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(TeacherHomeError<T>(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
