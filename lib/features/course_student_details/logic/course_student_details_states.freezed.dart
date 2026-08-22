// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'course_student_details_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CourseStudentDetailsStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CourseStudentDetailsStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CourseStudentDetailsStates<$T>()';
}


}

/// @nodoc
class $CourseStudentDetailsStatesCopyWith<T,$Res>  {
$CourseStudentDetailsStatesCopyWith(CourseStudentDetailsStates<T> _, $Res Function(CourseStudentDetailsStates<T>) __);
}


/// Adds pattern-matching-related methods to [CourseStudentDetailsStates].
extension CourseStudentDetailsStatesPatterns<T> on CourseStudentDetailsStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial<T> value)?  initial,TResult Function( LoadingCourseStudentDetails<T> value)?  loading,TResult Function( SuccessCourseStudentDetails<T> value)?  success,TResult Function( _Empty<T> value)?  empty,TResult Function( _Error<T> value)?  error,TResult Function( ErrorNotifyCourseStudentDetails<T> value)?  errorNotify,TResult Function( LoadingSendingNotify<T> value)?  loadingSendingNotify,TResult Function( SuccessNotifyCourseStudentDetails<T> value)?  successNotify,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case LoadingCourseStudentDetails() when loading != null:
return loading(_that);case SuccessCourseStudentDetails() when success != null:
return success(_that);case _Empty() when empty != null:
return empty(_that);case _Error() when error != null:
return error(_that);case ErrorNotifyCourseStudentDetails() when errorNotify != null:
return errorNotify(_that);case LoadingSendingNotify() when loadingSendingNotify != null:
return loadingSendingNotify(_that);case SuccessNotifyCourseStudentDetails() when successNotify != null:
return successNotify(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial<T> value)  initial,required TResult Function( LoadingCourseStudentDetails<T> value)  loading,required TResult Function( SuccessCourseStudentDetails<T> value)  success,required TResult Function( _Empty<T> value)  empty,required TResult Function( _Error<T> value)  error,required TResult Function( ErrorNotifyCourseStudentDetails<T> value)  errorNotify,required TResult Function( LoadingSendingNotify<T> value)  loadingSendingNotify,required TResult Function( SuccessNotifyCourseStudentDetails<T> value)  successNotify,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case LoadingCourseStudentDetails():
return loading(_that);case SuccessCourseStudentDetails():
return success(_that);case _Empty():
return empty(_that);case _Error():
return error(_that);case ErrorNotifyCourseStudentDetails():
return errorNotify(_that);case LoadingSendingNotify():
return loadingSendingNotify(_that);case SuccessNotifyCourseStudentDetails():
return successNotify(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial<T> value)?  initial,TResult? Function( LoadingCourseStudentDetails<T> value)?  loading,TResult? Function( SuccessCourseStudentDetails<T> value)?  success,TResult? Function( _Empty<T> value)?  empty,TResult? Function( _Error<T> value)?  error,TResult? Function( ErrorNotifyCourseStudentDetails<T> value)?  errorNotify,TResult? Function( LoadingSendingNotify<T> value)?  loadingSendingNotify,TResult? Function( SuccessNotifyCourseStudentDetails<T> value)?  successNotify,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case LoadingCourseStudentDetails() when loading != null:
return loading(_that);case SuccessCourseStudentDetails() when success != null:
return success(_that);case _Empty() when empty != null:
return empty(_that);case _Error() when error != null:
return error(_that);case ErrorNotifyCourseStudentDetails() when errorNotify != null:
return errorNotify(_that);case LoadingSendingNotify() when loadingSendingNotify != null:
return loadingSendingNotify(_that);case SuccessNotifyCourseStudentDetails() when successNotify != null:
return successNotify(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( T data)?  success,TResult Function()?  empty,TResult Function( String message)?  error,TResult Function( String message)?  errorNotify,TResult Function()?  loadingSendingNotify,TResult Function()?  successNotify,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case LoadingCourseStudentDetails() when loading != null:
return loading();case SuccessCourseStudentDetails() when success != null:
return success(_that.data);case _Empty() when empty != null:
return empty();case _Error() when error != null:
return error(_that.message);case ErrorNotifyCourseStudentDetails() when errorNotify != null:
return errorNotify(_that.message);case LoadingSendingNotify() when loadingSendingNotify != null:
return loadingSendingNotify();case SuccessNotifyCourseStudentDetails() when successNotify != null:
return successNotify();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( T data)  success,required TResult Function()  empty,required TResult Function( String message)  error,required TResult Function( String message)  errorNotify,required TResult Function()  loadingSendingNotify,required TResult Function()  successNotify,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case LoadingCourseStudentDetails():
return loading();case SuccessCourseStudentDetails():
return success(_that.data);case _Empty():
return empty();case _Error():
return error(_that.message);case ErrorNotifyCourseStudentDetails():
return errorNotify(_that.message);case LoadingSendingNotify():
return loadingSendingNotify();case SuccessNotifyCourseStudentDetails():
return successNotify();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( T data)?  success,TResult? Function()?  empty,TResult? Function( String message)?  error,TResult? Function( String message)?  errorNotify,TResult? Function()?  loadingSendingNotify,TResult? Function()?  successNotify,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case LoadingCourseStudentDetails() when loading != null:
return loading();case SuccessCourseStudentDetails() when success != null:
return success(_that.data);case _Empty() when empty != null:
return empty();case _Error() when error != null:
return error(_that.message);case ErrorNotifyCourseStudentDetails() when errorNotify != null:
return errorNotify(_that.message);case LoadingSendingNotify() when loadingSendingNotify != null:
return loadingSendingNotify();case SuccessNotifyCourseStudentDetails() when successNotify != null:
return successNotify();case _:
  return null;

}
}

}

/// @nodoc


class _Initial<T> implements CourseStudentDetailsStates<T> {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CourseStudentDetailsStates<$T>.initial()';
}


}




/// @nodoc


class LoadingCourseStudentDetails<T> implements CourseStudentDetailsStates<T> {
  const LoadingCourseStudentDetails();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingCourseStudentDetails<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CourseStudentDetailsStates<$T>.loading()';
}


}




/// @nodoc


class SuccessCourseStudentDetails<T> implements CourseStudentDetailsStates<T> {
  const SuccessCourseStudentDetails(this.data);
  

 final  T data;

/// Create a copy of CourseStudentDetailsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessCourseStudentDetailsCopyWith<T, SuccessCourseStudentDetails<T>> get copyWith => _$SuccessCourseStudentDetailsCopyWithImpl<T, SuccessCourseStudentDetails<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessCourseStudentDetails<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'CourseStudentDetailsStates<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessCourseStudentDetailsCopyWith<T,$Res> implements $CourseStudentDetailsStatesCopyWith<T, $Res> {
  factory $SuccessCourseStudentDetailsCopyWith(SuccessCourseStudentDetails<T> value, $Res Function(SuccessCourseStudentDetails<T>) _then) = _$SuccessCourseStudentDetailsCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessCourseStudentDetailsCopyWithImpl<T,$Res>
    implements $SuccessCourseStudentDetailsCopyWith<T, $Res> {
  _$SuccessCourseStudentDetailsCopyWithImpl(this._self, this._then);

  final SuccessCourseStudentDetails<T> _self;
  final $Res Function(SuccessCourseStudentDetails<T>) _then;

/// Create a copy of CourseStudentDetailsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessCourseStudentDetails<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class _Empty<T> implements CourseStudentDetailsStates<T> {
  const _Empty();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Empty<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CourseStudentDetailsStates<$T>.empty()';
}


}




/// @nodoc


class _Error<T> implements CourseStudentDetailsStates<T> {
  const _Error({required this.message});
  

 final  String message;

/// Create a copy of CourseStudentDetailsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<T, _Error<T>> get copyWith => __$ErrorCopyWithImpl<T, _Error<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'CourseStudentDetailsStates<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<T,$Res> implements $CourseStudentDetailsStatesCopyWith<T, $Res> {
  factory _$ErrorCopyWith(_Error<T> value, $Res Function(_Error<T>) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<T,$Res>
    implements _$ErrorCopyWith<T, $Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error<T> _self;
  final $Res Function(_Error<T>) _then;

/// Create a copy of CourseStudentDetailsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ErrorNotifyCourseStudentDetails<T> implements CourseStudentDetailsStates<T> {
  const ErrorNotifyCourseStudentDetails({required this.message});
  

 final  String message;

/// Create a copy of CourseStudentDetailsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorNotifyCourseStudentDetailsCopyWith<T, ErrorNotifyCourseStudentDetails<T>> get copyWith => _$ErrorNotifyCourseStudentDetailsCopyWithImpl<T, ErrorNotifyCourseStudentDetails<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorNotifyCourseStudentDetails<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'CourseStudentDetailsStates<$T>.errorNotify(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorNotifyCourseStudentDetailsCopyWith<T,$Res> implements $CourseStudentDetailsStatesCopyWith<T, $Res> {
  factory $ErrorNotifyCourseStudentDetailsCopyWith(ErrorNotifyCourseStudentDetails<T> value, $Res Function(ErrorNotifyCourseStudentDetails<T>) _then) = _$ErrorNotifyCourseStudentDetailsCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorNotifyCourseStudentDetailsCopyWithImpl<T,$Res>
    implements $ErrorNotifyCourseStudentDetailsCopyWith<T, $Res> {
  _$ErrorNotifyCourseStudentDetailsCopyWithImpl(this._self, this._then);

  final ErrorNotifyCourseStudentDetails<T> _self;
  final $Res Function(ErrorNotifyCourseStudentDetails<T>) _then;

/// Create a copy of CourseStudentDetailsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorNotifyCourseStudentDetails<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LoadingSendingNotify<T> implements CourseStudentDetailsStates<T> {
  const LoadingSendingNotify();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingSendingNotify<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CourseStudentDetailsStates<$T>.loadingSendingNotify()';
}


}




/// @nodoc


class SuccessNotifyCourseStudentDetails<T> implements CourseStudentDetailsStates<T> {
  const SuccessNotifyCourseStudentDetails();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessNotifyCourseStudentDetails<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CourseStudentDetailsStates<$T>.successNotify()';
}


}




// dart format on
