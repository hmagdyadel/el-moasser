// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quiz_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QuizStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'QuizStates<$T>()';
}


}

/// @nodoc
class $QuizStatesCopyWith<T,$Res>  {
$QuizStatesCopyWith(QuizStates<T> _, $Res Function(QuizStates<T>) __);
}


/// Adds pattern-matching-related methods to [QuizStates].
extension QuizStatesPatterns<T> on QuizStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InitialQuiz<T> value)?  initialQuiz,TResult Function( LoadingQuiz<T> value)?  loadingQuiz,TResult Function( EmptyQuizzes<T> value)?  emptyQuizzes,TResult Function( SuccessQuiz<T> value)?  successQuiz,TResult Function( SuccessSubmitted<T> value)?  successSubmitted,TResult Function( ErrorQuiz<T> value)?  errorQuiz,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InitialQuiz() when initialQuiz != null:
return initialQuiz(_that);case LoadingQuiz() when loadingQuiz != null:
return loadingQuiz(_that);case EmptyQuizzes() when emptyQuizzes != null:
return emptyQuizzes(_that);case SuccessQuiz() when successQuiz != null:
return successQuiz(_that);case SuccessSubmitted() when successSubmitted != null:
return successSubmitted(_that);case ErrorQuiz() when errorQuiz != null:
return errorQuiz(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InitialQuiz<T> value)  initialQuiz,required TResult Function( LoadingQuiz<T> value)  loadingQuiz,required TResult Function( EmptyQuizzes<T> value)  emptyQuizzes,required TResult Function( SuccessQuiz<T> value)  successQuiz,required TResult Function( SuccessSubmitted<T> value)  successSubmitted,required TResult Function( ErrorQuiz<T> value)  errorQuiz,}){
final _that = this;
switch (_that) {
case InitialQuiz():
return initialQuiz(_that);case LoadingQuiz():
return loadingQuiz(_that);case EmptyQuizzes():
return emptyQuizzes(_that);case SuccessQuiz():
return successQuiz(_that);case SuccessSubmitted():
return successSubmitted(_that);case ErrorQuiz():
return errorQuiz(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InitialQuiz<T> value)?  initialQuiz,TResult? Function( LoadingQuiz<T> value)?  loadingQuiz,TResult? Function( EmptyQuizzes<T> value)?  emptyQuizzes,TResult? Function( SuccessQuiz<T> value)?  successQuiz,TResult? Function( SuccessSubmitted<T> value)?  successSubmitted,TResult? Function( ErrorQuiz<T> value)?  errorQuiz,}){
final _that = this;
switch (_that) {
case InitialQuiz() when initialQuiz != null:
return initialQuiz(_that);case LoadingQuiz() when loadingQuiz != null:
return loadingQuiz(_that);case EmptyQuizzes() when emptyQuizzes != null:
return emptyQuizzes(_that);case SuccessQuiz() when successQuiz != null:
return successQuiz(_that);case SuccessSubmitted() when successSubmitted != null:
return successSubmitted(_that);case ErrorQuiz() when errorQuiz != null:
return errorQuiz(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initialQuiz,TResult Function()?  loadingQuiz,TResult Function()?  emptyQuizzes,TResult Function( T? data)?  successQuiz,TResult Function( T? data)?  successSubmitted,TResult Function( String message)?  errorQuiz,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InitialQuiz() when initialQuiz != null:
return initialQuiz();case LoadingQuiz() when loadingQuiz != null:
return loadingQuiz();case EmptyQuizzes() when emptyQuizzes != null:
return emptyQuizzes();case SuccessQuiz() when successQuiz != null:
return successQuiz(_that.data);case SuccessSubmitted() when successSubmitted != null:
return successSubmitted(_that.data);case ErrorQuiz() when errorQuiz != null:
return errorQuiz(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initialQuiz,required TResult Function()  loadingQuiz,required TResult Function()  emptyQuizzes,required TResult Function( T? data)  successQuiz,required TResult Function( T? data)  successSubmitted,required TResult Function( String message)  errorQuiz,}) {final _that = this;
switch (_that) {
case InitialQuiz():
return initialQuiz();case LoadingQuiz():
return loadingQuiz();case EmptyQuizzes():
return emptyQuizzes();case SuccessQuiz():
return successQuiz(_that.data);case SuccessSubmitted():
return successSubmitted(_that.data);case ErrorQuiz():
return errorQuiz(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initialQuiz,TResult? Function()?  loadingQuiz,TResult? Function()?  emptyQuizzes,TResult? Function( T? data)?  successQuiz,TResult? Function( T? data)?  successSubmitted,TResult? Function( String message)?  errorQuiz,}) {final _that = this;
switch (_that) {
case InitialQuiz() when initialQuiz != null:
return initialQuiz();case LoadingQuiz() when loadingQuiz != null:
return loadingQuiz();case EmptyQuizzes() when emptyQuizzes != null:
return emptyQuizzes();case SuccessQuiz() when successQuiz != null:
return successQuiz(_that.data);case SuccessSubmitted() when successSubmitted != null:
return successSubmitted(_that.data);case ErrorQuiz() when errorQuiz != null:
return errorQuiz(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class InitialQuiz<T> implements QuizStates<T> {
  const InitialQuiz();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InitialQuiz<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'QuizStates<$T>.initialQuiz()';
}


}




/// @nodoc


class LoadingQuiz<T> implements QuizStates<T> {
  const LoadingQuiz();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingQuiz<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'QuizStates<$T>.loadingQuiz()';
}


}




/// @nodoc


class EmptyQuizzes<T> implements QuizStates<T> {
  const EmptyQuizzes();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptyQuizzes<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'QuizStates<$T>.emptyQuizzes()';
}


}




/// @nodoc


class SuccessQuiz<T> implements QuizStates<T> {
  const SuccessQuiz([this.data]);
  

 final  T? data;

/// Create a copy of QuizStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessQuizCopyWith<T, SuccessQuiz<T>> get copyWith => _$SuccessQuizCopyWithImpl<T, SuccessQuiz<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessQuiz<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'QuizStates<$T>.successQuiz(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessQuizCopyWith<T,$Res> implements $QuizStatesCopyWith<T, $Res> {
  factory $SuccessQuizCopyWith(SuccessQuiz<T> value, $Res Function(SuccessQuiz<T>) _then) = _$SuccessQuizCopyWithImpl;
@useResult
$Res call({
 T? data
});




}
/// @nodoc
class _$SuccessQuizCopyWithImpl<T,$Res>
    implements $SuccessQuizCopyWith<T, $Res> {
  _$SuccessQuizCopyWithImpl(this._self, this._then);

  final SuccessQuiz<T> _self;
  final $Res Function(SuccessQuiz<T>) _then;

/// Create a copy of QuizStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessQuiz<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T?,
  ));
}


}

/// @nodoc


class SuccessSubmitted<T> implements QuizStates<T> {
  const SuccessSubmitted([this.data]);
  

 final  T? data;

/// Create a copy of QuizStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessSubmittedCopyWith<T, SuccessSubmitted<T>> get copyWith => _$SuccessSubmittedCopyWithImpl<T, SuccessSubmitted<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessSubmitted<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'QuizStates<$T>.successSubmitted(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessSubmittedCopyWith<T,$Res> implements $QuizStatesCopyWith<T, $Res> {
  factory $SuccessSubmittedCopyWith(SuccessSubmitted<T> value, $Res Function(SuccessSubmitted<T>) _then) = _$SuccessSubmittedCopyWithImpl;
@useResult
$Res call({
 T? data
});




}
/// @nodoc
class _$SuccessSubmittedCopyWithImpl<T,$Res>
    implements $SuccessSubmittedCopyWith<T, $Res> {
  _$SuccessSubmittedCopyWithImpl(this._self, this._then);

  final SuccessSubmitted<T> _self;
  final $Res Function(SuccessSubmitted<T>) _then;

/// Create a copy of QuizStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessSubmitted<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T?,
  ));
}


}

/// @nodoc


class ErrorQuiz<T> implements QuizStates<T> {
  const ErrorQuiz({required this.message});
  

 final  String message;

/// Create a copy of QuizStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorQuizCopyWith<T, ErrorQuiz<T>> get copyWith => _$ErrorQuizCopyWithImpl<T, ErrorQuiz<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorQuiz<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'QuizStates<$T>.errorQuiz(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorQuizCopyWith<T,$Res> implements $QuizStatesCopyWith<T, $Res> {
  factory $ErrorQuizCopyWith(ErrorQuiz<T> value, $Res Function(ErrorQuiz<T>) _then) = _$ErrorQuizCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorQuizCopyWithImpl<T,$Res>
    implements $ErrorQuizCopyWith<T, $Res> {
  _$ErrorQuizCopyWithImpl(this._self, this._then);

  final ErrorQuiz<T> _self;
  final $Res Function(ErrorQuiz<T>) _then;

/// Create a copy of QuizStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorQuiz<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
