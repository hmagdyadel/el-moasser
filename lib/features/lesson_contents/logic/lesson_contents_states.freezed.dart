// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lesson_contents_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LessonContentsStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LessonContentsStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LessonContentsStates<$T>()';
}


}

/// @nodoc
class $LessonContentsStatesCopyWith<T,$Res>  {
$LessonContentsStatesCopyWith(LessonContentsStates<T> _, $Res Function(LessonContentsStates<T>) __);
}


/// Adds pattern-matching-related methods to [LessonContentsStates].
extension LessonContentsStatesPatterns<T> on LessonContentsStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial<T> value)?  initial,TResult Function( Loading<T> value)?  loading,TResult Function( Loaded<T> value)?  loaded,TResult Function( EmptyInput<T> value)?  emptyInput,TResult Function( Success<T> value)?  success,TResult Function( Error<T> value)?  error,TResult Function( LoadingBookmark<T> value)?  loadingBookmark,TResult Function( SuccessBookmark<T> value)?  successBookmark,TResult Function( ErrorBookmark<T> value)?  errorBookmark,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case EmptyInput() when emptyInput != null:
return emptyInput(_that);case Success() when success != null:
return success(_that);case Error() when error != null:
return error(_that);case LoadingBookmark() when loadingBookmark != null:
return loadingBookmark(_that);case SuccessBookmark() when successBookmark != null:
return successBookmark(_that);case ErrorBookmark() when errorBookmark != null:
return errorBookmark(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial<T> value)  initial,required TResult Function( Loading<T> value)  loading,required TResult Function( Loaded<T> value)  loaded,required TResult Function( EmptyInput<T> value)  emptyInput,required TResult Function( Success<T> value)  success,required TResult Function( Error<T> value)  error,required TResult Function( LoadingBookmark<T> value)  loadingBookmark,required TResult Function( SuccessBookmark<T> value)  successBookmark,required TResult Function( ErrorBookmark<T> value)  errorBookmark,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case Loading():
return loading(_that);case Loaded():
return loaded(_that);case EmptyInput():
return emptyInput(_that);case Success():
return success(_that);case Error():
return error(_that);case LoadingBookmark():
return loadingBookmark(_that);case SuccessBookmark():
return successBookmark(_that);case ErrorBookmark():
return errorBookmark(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial<T> value)?  initial,TResult? Function( Loading<T> value)?  loading,TResult? Function( Loaded<T> value)?  loaded,TResult? Function( EmptyInput<T> value)?  emptyInput,TResult? Function( Success<T> value)?  success,TResult? Function( Error<T> value)?  error,TResult? Function( LoadingBookmark<T> value)?  loadingBookmark,TResult? Function( SuccessBookmark<T> value)?  successBookmark,TResult? Function( ErrorBookmark<T> value)?  errorBookmark,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case EmptyInput() when emptyInput != null:
return emptyInput(_that);case Success() when success != null:
return success(_that);case Error() when error != null:
return error(_that);case LoadingBookmark() when loadingBookmark != null:
return loadingBookmark(_that);case SuccessBookmark() when successBookmark != null:
return successBookmark(_that);case ErrorBookmark() when errorBookmark != null:
return errorBookmark(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  loaded,TResult Function()?  emptyInput,TResult Function( T data)?  success,TResult Function( String message)?  error,TResult Function()?  loadingBookmark,TResult Function()?  successBookmark,TResult Function( String message)?  errorBookmark,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case Loaded() when loaded != null:
return loaded();case EmptyInput() when emptyInput != null:
return emptyInput();case Success() when success != null:
return success(_that.data);case Error() when error != null:
return error(_that.message);case LoadingBookmark() when loadingBookmark != null:
return loadingBookmark();case SuccessBookmark() when successBookmark != null:
return successBookmark();case ErrorBookmark() when errorBookmark != null:
return errorBookmark(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  loaded,required TResult Function()  emptyInput,required TResult Function( T data)  success,required TResult Function( String message)  error,required TResult Function()  loadingBookmark,required TResult Function()  successBookmark,required TResult Function( String message)  errorBookmark,}) {final _that = this;
switch (_that) {
case Initial():
return initial();case Loading():
return loading();case Loaded():
return loaded();case EmptyInput():
return emptyInput();case Success():
return success(_that.data);case Error():
return error(_that.message);case LoadingBookmark():
return loadingBookmark();case SuccessBookmark():
return successBookmark();case ErrorBookmark():
return errorBookmark(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  loaded,TResult? Function()?  emptyInput,TResult? Function( T data)?  success,TResult? Function( String message)?  error,TResult? Function()?  loadingBookmark,TResult? Function()?  successBookmark,TResult? Function( String message)?  errorBookmark,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case Loaded() when loaded != null:
return loaded();case EmptyInput() when emptyInput != null:
return emptyInput();case Success() when success != null:
return success(_that.data);case Error() when error != null:
return error(_that.message);case LoadingBookmark() when loadingBookmark != null:
return loadingBookmark();case SuccessBookmark() when successBookmark != null:
return successBookmark();case ErrorBookmark() when errorBookmark != null:
return errorBookmark(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class Initial<T> implements LessonContentsStates<T> {
  const Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LessonContentsStates<$T>.initial()';
}


}




/// @nodoc


class Loading<T> implements LessonContentsStates<T> {
  const Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LessonContentsStates<$T>.loading()';
}


}




/// @nodoc


class Loaded<T> implements LessonContentsStates<T> {
  const Loaded();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loaded<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LessonContentsStates<$T>.loaded()';
}


}




/// @nodoc


class EmptyInput<T> implements LessonContentsStates<T> {
  const EmptyInput();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptyInput<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LessonContentsStates<$T>.emptyInput()';
}


}




/// @nodoc


class Success<T> implements LessonContentsStates<T> {
  const Success(this.data);
  

 final  T data;

/// Create a copy of LessonContentsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessCopyWith<T, Success<T>> get copyWith => _$SuccessCopyWithImpl<T, Success<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Success<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'LessonContentsStates<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessCopyWith<T,$Res> implements $LessonContentsStatesCopyWith<T, $Res> {
  factory $SuccessCopyWith(Success<T> value, $Res Function(Success<T>) _then) = _$SuccessCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessCopyWithImpl<T,$Res>
    implements $SuccessCopyWith<T, $Res> {
  _$SuccessCopyWithImpl(this._self, this._then);

  final Success<T> _self;
  final $Res Function(Success<T>) _then;

/// Create a copy of LessonContentsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(Success<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class Error<T> implements LessonContentsStates<T> {
  const Error({required this.message});
  

 final  String message;

/// Create a copy of LessonContentsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorCopyWith<T, Error<T>> get copyWith => _$ErrorCopyWithImpl<T, Error<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Error<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'LessonContentsStates<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorCopyWith<T,$Res> implements $LessonContentsStatesCopyWith<T, $Res> {
  factory $ErrorCopyWith(Error<T> value, $Res Function(Error<T>) _then) = _$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorCopyWithImpl<T,$Res>
    implements $ErrorCopyWith<T, $Res> {
  _$ErrorCopyWithImpl(this._self, this._then);

  final Error<T> _self;
  final $Res Function(Error<T>) _then;

/// Create a copy of LessonContentsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(Error<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LoadingBookmark<T> implements LessonContentsStates<T> {
  const LoadingBookmark();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingBookmark<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LessonContentsStates<$T>.loadingBookmark()';
}


}




/// @nodoc


class SuccessBookmark<T> implements LessonContentsStates<T> {
  const SuccessBookmark();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessBookmark<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LessonContentsStates<$T>.successBookmark()';
}


}




/// @nodoc


class ErrorBookmark<T> implements LessonContentsStates<T> {
  const ErrorBookmark({required this.message});
  

 final  String message;

/// Create a copy of LessonContentsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorBookmarkCopyWith<T, ErrorBookmark<T>> get copyWith => _$ErrorBookmarkCopyWithImpl<T, ErrorBookmark<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorBookmark<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'LessonContentsStates<$T>.errorBookmark(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorBookmarkCopyWith<T,$Res> implements $LessonContentsStatesCopyWith<T, $Res> {
  factory $ErrorBookmarkCopyWith(ErrorBookmark<T> value, $Res Function(ErrorBookmark<T>) _then) = _$ErrorBookmarkCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorBookmarkCopyWithImpl<T,$Res>
    implements $ErrorBookmarkCopyWith<T, $Res> {
  _$ErrorBookmarkCopyWithImpl(this._self, this._then);

  final ErrorBookmark<T> _self;
  final $Res Function(ErrorBookmark<T>) _then;

/// Create a copy of LessonContentsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorBookmark<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
