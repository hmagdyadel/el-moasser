// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teacher_questions_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TeacherQuestionsState<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeacherQuestionsState<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeacherQuestionsState<$T>()';
}


}

/// @nodoc
class $TeacherQuestionsStateCopyWith<T,$Res>  {
$TeacherQuestionsStateCopyWith(TeacherQuestionsState<T> _, $Res Function(TeacherQuestionsState<T>) __);
}


/// Adds pattern-matching-related methods to [TeacherQuestionsState].
extension TeacherQuestionsStatePatterns<T> on TeacherQuestionsState<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InitialTeacherQuestions<T> value)?  initial,TResult Function( LoadingTeacherQuestions<T> value)?  loading,TResult Function( EmptyTeacherQuestions<T> value)?  empty,TResult Function( SuccessTeacherQuestions<T> value)?  success,TResult Function( ErrorTeacherQuestions<T> value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InitialTeacherQuestions() when initial != null:
return initial(_that);case LoadingTeacherQuestions() when loading != null:
return loading(_that);case EmptyTeacherQuestions() when empty != null:
return empty(_that);case SuccessTeacherQuestions() when success != null:
return success(_that);case ErrorTeacherQuestions() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InitialTeacherQuestions<T> value)  initial,required TResult Function( LoadingTeacherQuestions<T> value)  loading,required TResult Function( EmptyTeacherQuestions<T> value)  empty,required TResult Function( SuccessTeacherQuestions<T> value)  success,required TResult Function( ErrorTeacherQuestions<T> value)  error,}){
final _that = this;
switch (_that) {
case InitialTeacherQuestions():
return initial(_that);case LoadingTeacherQuestions():
return loading(_that);case EmptyTeacherQuestions():
return empty(_that);case SuccessTeacherQuestions():
return success(_that);case ErrorTeacherQuestions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InitialTeacherQuestions<T> value)?  initial,TResult? Function( LoadingTeacherQuestions<T> value)?  loading,TResult? Function( EmptyTeacherQuestions<T> value)?  empty,TResult? Function( SuccessTeacherQuestions<T> value)?  success,TResult? Function( ErrorTeacherQuestions<T> value)?  error,}){
final _that = this;
switch (_that) {
case InitialTeacherQuestions() when initial != null:
return initial(_that);case LoadingTeacherQuestions() when loading != null:
return loading(_that);case EmptyTeacherQuestions() when empty != null:
return empty(_that);case SuccessTeacherQuestions() when success != null:
return success(_that);case ErrorTeacherQuestions() when error != null:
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
case InitialTeacherQuestions() when initial != null:
return initial();case LoadingTeacherQuestions() when loading != null:
return loading();case EmptyTeacherQuestions() when empty != null:
return empty();case SuccessTeacherQuestions() when success != null:
return success(_that.data);case ErrorTeacherQuestions() when error != null:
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
case InitialTeacherQuestions():
return initial();case LoadingTeacherQuestions():
return loading();case EmptyTeacherQuestions():
return empty();case SuccessTeacherQuestions():
return success(_that.data);case ErrorTeacherQuestions():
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
case InitialTeacherQuestions() when initial != null:
return initial();case LoadingTeacherQuestions() when loading != null:
return loading();case EmptyTeacherQuestions() when empty != null:
return empty();case SuccessTeacherQuestions() when success != null:
return success(_that.data);case ErrorTeacherQuestions() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class InitialTeacherQuestions<T> implements TeacherQuestionsState<T> {
  const InitialTeacherQuestions();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InitialTeacherQuestions<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeacherQuestionsState<$T>.initial()';
}


}




/// @nodoc


class LoadingTeacherQuestions<T> implements TeacherQuestionsState<T> {
  const LoadingTeacherQuestions();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingTeacherQuestions<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeacherQuestionsState<$T>.loading()';
}


}




/// @nodoc


class EmptyTeacherQuestions<T> implements TeacherQuestionsState<T> {
  const EmptyTeacherQuestions();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptyTeacherQuestions<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeacherQuestionsState<$T>.empty()';
}


}




/// @nodoc


class SuccessTeacherQuestions<T> implements TeacherQuestionsState<T> {
  const SuccessTeacherQuestions(this.data);
  

 final  T data;

/// Create a copy of TeacherQuestionsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessTeacherQuestionsCopyWith<T, SuccessTeacherQuestions<T>> get copyWith => _$SuccessTeacherQuestionsCopyWithImpl<T, SuccessTeacherQuestions<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessTeacherQuestions<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'TeacherQuestionsState<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessTeacherQuestionsCopyWith<T,$Res> implements $TeacherQuestionsStateCopyWith<T, $Res> {
  factory $SuccessTeacherQuestionsCopyWith(SuccessTeacherQuestions<T> value, $Res Function(SuccessTeacherQuestions<T>) _then) = _$SuccessTeacherQuestionsCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessTeacherQuestionsCopyWithImpl<T,$Res>
    implements $SuccessTeacherQuestionsCopyWith<T, $Res> {
  _$SuccessTeacherQuestionsCopyWithImpl(this._self, this._then);

  final SuccessTeacherQuestions<T> _self;
  final $Res Function(SuccessTeacherQuestions<T>) _then;

/// Create a copy of TeacherQuestionsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessTeacherQuestions<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class ErrorTeacherQuestions<T> implements TeacherQuestionsState<T> {
  const ErrorTeacherQuestions({required this.message});
  

 final  String message;

/// Create a copy of TeacherQuestionsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorTeacherQuestionsCopyWith<T, ErrorTeacherQuestions<T>> get copyWith => _$ErrorTeacherQuestionsCopyWithImpl<T, ErrorTeacherQuestions<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorTeacherQuestions<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'TeacherQuestionsState<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorTeacherQuestionsCopyWith<T,$Res> implements $TeacherQuestionsStateCopyWith<T, $Res> {
  factory $ErrorTeacherQuestionsCopyWith(ErrorTeacherQuestions<T> value, $Res Function(ErrorTeacherQuestions<T>) _then) = _$ErrorTeacherQuestionsCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorTeacherQuestionsCopyWithImpl<T,$Res>
    implements $ErrorTeacherQuestionsCopyWith<T, $Res> {
  _$ErrorTeacherQuestionsCopyWithImpl(this._self, this._then);

  final ErrorTeacherQuestions<T> _self;
  final $Res Function(ErrorTeacherQuestions<T>) _then;

/// Create a copy of TeacherQuestionsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorTeacherQuestions<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
