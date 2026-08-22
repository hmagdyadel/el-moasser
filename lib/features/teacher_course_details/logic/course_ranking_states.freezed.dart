// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'course_ranking_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CourseRankingStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CourseRankingStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CourseRankingStates<$T>()';
}


}

/// @nodoc
class $CourseRankingStatesCopyWith<T,$Res>  {
$CourseRankingStatesCopyWith(CourseRankingStates<T> _, $Res Function(CourseRankingStates<T>) __);
}


/// Adds pattern-matching-related methods to [CourseRankingStates].
extension CourseRankingStatesPatterns<T> on CourseRankingStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InitialCourseRanking<T> value)?  initial,TResult Function( LoadingCourseRanking<T> value)?  loading,TResult Function( LoadedCourseRanking<T> value)?  loaded,TResult Function( EmptyCourseRanking<T> value)?  empty,TResult Function( SuccessCourseRanking<T> value)?  success,TResult Function( ErrorCourseRanking<T> value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InitialCourseRanking() when initial != null:
return initial(_that);case LoadingCourseRanking() when loading != null:
return loading(_that);case LoadedCourseRanking() when loaded != null:
return loaded(_that);case EmptyCourseRanking() when empty != null:
return empty(_that);case SuccessCourseRanking() when success != null:
return success(_that);case ErrorCourseRanking() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InitialCourseRanking<T> value)  initial,required TResult Function( LoadingCourseRanking<T> value)  loading,required TResult Function( LoadedCourseRanking<T> value)  loaded,required TResult Function( EmptyCourseRanking<T> value)  empty,required TResult Function( SuccessCourseRanking<T> value)  success,required TResult Function( ErrorCourseRanking<T> value)  error,}){
final _that = this;
switch (_that) {
case InitialCourseRanking():
return initial(_that);case LoadingCourseRanking():
return loading(_that);case LoadedCourseRanking():
return loaded(_that);case EmptyCourseRanking():
return empty(_that);case SuccessCourseRanking():
return success(_that);case ErrorCourseRanking():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InitialCourseRanking<T> value)?  initial,TResult? Function( LoadingCourseRanking<T> value)?  loading,TResult? Function( LoadedCourseRanking<T> value)?  loaded,TResult? Function( EmptyCourseRanking<T> value)?  empty,TResult? Function( SuccessCourseRanking<T> value)?  success,TResult? Function( ErrorCourseRanking<T> value)?  error,}){
final _that = this;
switch (_that) {
case InitialCourseRanking() when initial != null:
return initial(_that);case LoadingCourseRanking() when loading != null:
return loading(_that);case LoadedCourseRanking() when loaded != null:
return loaded(_that);case EmptyCourseRanking() when empty != null:
return empty(_that);case SuccessCourseRanking() when success != null:
return success(_that);case ErrorCourseRanking() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  loaded,TResult Function()?  empty,TResult Function( T data)?  success,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InitialCourseRanking() when initial != null:
return initial();case LoadingCourseRanking() when loading != null:
return loading();case LoadedCourseRanking() when loaded != null:
return loaded();case EmptyCourseRanking() when empty != null:
return empty();case SuccessCourseRanking() when success != null:
return success(_that.data);case ErrorCourseRanking() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  loaded,required TResult Function()  empty,required TResult Function( T data)  success,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case InitialCourseRanking():
return initial();case LoadingCourseRanking():
return loading();case LoadedCourseRanking():
return loaded();case EmptyCourseRanking():
return empty();case SuccessCourseRanking():
return success(_that.data);case ErrorCourseRanking():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  loaded,TResult? Function()?  empty,TResult? Function( T data)?  success,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case InitialCourseRanking() when initial != null:
return initial();case LoadingCourseRanking() when loading != null:
return loading();case LoadedCourseRanking() when loaded != null:
return loaded();case EmptyCourseRanking() when empty != null:
return empty();case SuccessCourseRanking() when success != null:
return success(_that.data);case ErrorCourseRanking() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class InitialCourseRanking<T> implements CourseRankingStates<T> {
  const InitialCourseRanking();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InitialCourseRanking<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CourseRankingStates<$T>.initial()';
}


}




/// @nodoc


class LoadingCourseRanking<T> implements CourseRankingStates<T> {
  const LoadingCourseRanking();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingCourseRanking<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CourseRankingStates<$T>.loading()';
}


}




/// @nodoc


class LoadedCourseRanking<T> implements CourseRankingStates<T> {
  const LoadedCourseRanking();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadedCourseRanking<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CourseRankingStates<$T>.loaded()';
}


}




/// @nodoc


class EmptyCourseRanking<T> implements CourseRankingStates<T> {
  const EmptyCourseRanking();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptyCourseRanking<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CourseRankingStates<$T>.empty()';
}


}




/// @nodoc


class SuccessCourseRanking<T> implements CourseRankingStates<T> {
  const SuccessCourseRanking(this.data);
  

 final  T data;

/// Create a copy of CourseRankingStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessCourseRankingCopyWith<T, SuccessCourseRanking<T>> get copyWith => _$SuccessCourseRankingCopyWithImpl<T, SuccessCourseRanking<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessCourseRanking<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'CourseRankingStates<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessCourseRankingCopyWith<T,$Res> implements $CourseRankingStatesCopyWith<T, $Res> {
  factory $SuccessCourseRankingCopyWith(SuccessCourseRanking<T> value, $Res Function(SuccessCourseRanking<T>) _then) = _$SuccessCourseRankingCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessCourseRankingCopyWithImpl<T,$Res>
    implements $SuccessCourseRankingCopyWith<T, $Res> {
  _$SuccessCourseRankingCopyWithImpl(this._self, this._then);

  final SuccessCourseRanking<T> _self;
  final $Res Function(SuccessCourseRanking<T>) _then;

/// Create a copy of CourseRankingStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessCourseRanking<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class ErrorCourseRanking<T> implements CourseRankingStates<T> {
  const ErrorCourseRanking({required this.message});
  

 final  String message;

/// Create a copy of CourseRankingStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorCourseRankingCopyWith<T, ErrorCourseRanking<T>> get copyWith => _$ErrorCourseRankingCopyWithImpl<T, ErrorCourseRanking<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorCourseRanking<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'CourseRankingStates<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorCourseRankingCopyWith<T,$Res> implements $CourseRankingStatesCopyWith<T, $Res> {
  factory $ErrorCourseRankingCopyWith(ErrorCourseRanking<T> value, $Res Function(ErrorCourseRanking<T>) _then) = _$ErrorCourseRankingCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorCourseRankingCopyWithImpl<T,$Res>
    implements $ErrorCourseRankingCopyWith<T, $Res> {
  _$ErrorCourseRankingCopyWithImpl(this._self, this._then);

  final ErrorCourseRanking<T> _self;
  final $Res Function(ErrorCourseRanking<T>) _then;

/// Create a copy of CourseRankingStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorCourseRanking<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
