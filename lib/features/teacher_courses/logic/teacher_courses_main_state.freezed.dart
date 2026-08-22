// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teacher_courses_main_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TeacherCoursesMainState<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeacherCoursesMainState<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeacherCoursesMainState<$T>()';
}


}

/// @nodoc
class $TeacherCoursesMainStateCopyWith<T,$Res>  {
$TeacherCoursesMainStateCopyWith(TeacherCoursesMainState<T> _, $Res Function(TeacherCoursesMainState<T>) __);
}


/// Adds pattern-matching-related methods to [TeacherCoursesMainState].
extension TeacherCoursesMainStatePatterns<T> on TeacherCoursesMainState<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial<T> value)?  initial,TResult Function( LoadingTeacherCourse<T> value)?  loading,TResult Function( EmptyTeacherCourse<T> value)?  empty,TResult Function( SuccessTeacherCourse<T> value)?  success,TResult Function( ErrorTeacherCourse<T> value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case LoadingTeacherCourse() when loading != null:
return loading(_that);case EmptyTeacherCourse() when empty != null:
return empty(_that);case SuccessTeacherCourse() when success != null:
return success(_that);case ErrorTeacherCourse() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial<T> value)  initial,required TResult Function( LoadingTeacherCourse<T> value)  loading,required TResult Function( EmptyTeacherCourse<T> value)  empty,required TResult Function( SuccessTeacherCourse<T> value)  success,required TResult Function( ErrorTeacherCourse<T> value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case LoadingTeacherCourse():
return loading(_that);case EmptyTeacherCourse():
return empty(_that);case SuccessTeacherCourse():
return success(_that);case ErrorTeacherCourse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial<T> value)?  initial,TResult? Function( LoadingTeacherCourse<T> value)?  loading,TResult? Function( EmptyTeacherCourse<T> value)?  empty,TResult? Function( SuccessTeacherCourse<T> value)?  success,TResult? Function( ErrorTeacherCourse<T> value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case LoadingTeacherCourse() when loading != null:
return loading(_that);case EmptyTeacherCourse() when empty != null:
return empty(_that);case SuccessTeacherCourse() when success != null:
return success(_that);case ErrorTeacherCourse() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  empty,TResult Function( T data)?  success,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case LoadingTeacherCourse() when loading != null:
return loading();case EmptyTeacherCourse() when empty != null:
return empty();case SuccessTeacherCourse() when success != null:
return success(_that.data);case ErrorTeacherCourse() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  empty,required TResult Function( T data)  success,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case LoadingTeacherCourse():
return loading();case EmptyTeacherCourse():
return empty();case SuccessTeacherCourse():
return success(_that.data);case ErrorTeacherCourse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  empty,TResult? Function( T data)?  success,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case LoadingTeacherCourse() when loading != null:
return loading();case EmptyTeacherCourse() when empty != null:
return empty();case SuccessTeacherCourse() when success != null:
return success(_that.data);case ErrorTeacherCourse() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial<T> implements TeacherCoursesMainState<T> {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeacherCoursesMainState<$T>.initial()';
}


}




/// @nodoc


class LoadingTeacherCourse<T> implements TeacherCoursesMainState<T> {
  const LoadingTeacherCourse();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingTeacherCourse<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeacherCoursesMainState<$T>.loading()';
}


}




/// @nodoc


class EmptyTeacherCourse<T> implements TeacherCoursesMainState<T> {
  const EmptyTeacherCourse();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptyTeacherCourse<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeacherCoursesMainState<$T>.empty()';
}


}




/// @nodoc


class SuccessTeacherCourse<T> implements TeacherCoursesMainState<T> {
  const SuccessTeacherCourse(this.data);
  

 final  T data;

/// Create a copy of TeacherCoursesMainState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessTeacherCourseCopyWith<T, SuccessTeacherCourse<T>> get copyWith => _$SuccessTeacherCourseCopyWithImpl<T, SuccessTeacherCourse<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessTeacherCourse<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'TeacherCoursesMainState<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessTeacherCourseCopyWith<T,$Res> implements $TeacherCoursesMainStateCopyWith<T, $Res> {
  factory $SuccessTeacherCourseCopyWith(SuccessTeacherCourse<T> value, $Res Function(SuccessTeacherCourse<T>) _then) = _$SuccessTeacherCourseCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessTeacherCourseCopyWithImpl<T,$Res>
    implements $SuccessTeacherCourseCopyWith<T, $Res> {
  _$SuccessTeacherCourseCopyWithImpl(this._self, this._then);

  final SuccessTeacherCourse<T> _self;
  final $Res Function(SuccessTeacherCourse<T>) _then;

/// Create a copy of TeacherCoursesMainState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessTeacherCourse<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class ErrorTeacherCourse<T> implements TeacherCoursesMainState<T> {
  const ErrorTeacherCourse({required this.message});
  

 final  String message;

/// Create a copy of TeacherCoursesMainState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorTeacherCourseCopyWith<T, ErrorTeacherCourse<T>> get copyWith => _$ErrorTeacherCourseCopyWithImpl<T, ErrorTeacherCourse<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorTeacherCourse<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'TeacherCoursesMainState<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorTeacherCourseCopyWith<T,$Res> implements $TeacherCoursesMainStateCopyWith<T, $Res> {
  factory $ErrorTeacherCourseCopyWith(ErrorTeacherCourse<T> value, $Res Function(ErrorTeacherCourse<T>) _then) = _$ErrorTeacherCourseCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorTeacherCourseCopyWithImpl<T,$Res>
    implements $ErrorTeacherCourseCopyWith<T, $Res> {
  _$ErrorTeacherCourseCopyWithImpl(this._self, this._then);

  final ErrorTeacherCourse<T> _self;
  final $Res Function(ErrorTeacherCourse<T>) _then;

/// Create a copy of TeacherCoursesMainState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorTeacherCourse<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
