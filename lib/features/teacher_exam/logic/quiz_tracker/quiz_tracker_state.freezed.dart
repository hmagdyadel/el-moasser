// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quiz_tracker_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QuizTrackerState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizTrackerState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'QuizTrackerState()';
}


}

/// @nodoc
class $QuizTrackerStateCopyWith<$Res>  {
$QuizTrackerStateCopyWith(QuizTrackerState _, $Res Function(QuizTrackerState) __);
}


/// Adds pattern-matching-related methods to [QuizTrackerState].
extension QuizTrackerStatePatterns on QuizTrackerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InitialQuizTracker value)?  initial,TResult Function( LoadingQuizTracker value)?  loading,TResult Function( SuccessQuizTracker value)?  success,TResult Function( ErrorQuizTracker value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InitialQuizTracker() when initial != null:
return initial(_that);case LoadingQuizTracker() when loading != null:
return loading(_that);case SuccessQuizTracker() when success != null:
return success(_that);case ErrorQuizTracker() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InitialQuizTracker value)  initial,required TResult Function( LoadingQuizTracker value)  loading,required TResult Function( SuccessQuizTracker value)  success,required TResult Function( ErrorQuizTracker value)  error,}){
final _that = this;
switch (_that) {
case InitialQuizTracker():
return initial(_that);case LoadingQuizTracker():
return loading(_that);case SuccessQuizTracker():
return success(_that);case ErrorQuizTracker():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InitialQuizTracker value)?  initial,TResult? Function( LoadingQuizTracker value)?  loading,TResult? Function( SuccessQuizTracker value)?  success,TResult? Function( ErrorQuizTracker value)?  error,}){
final _that = this;
switch (_that) {
case InitialQuizTracker() when initial != null:
return initial(_that);case LoadingQuizTracker() when loading != null:
return loading(_that);case SuccessQuizTracker() when success != null:
return success(_that);case ErrorQuizTracker() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<QuizTrackerItem> students)?  success,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InitialQuizTracker() when initial != null:
return initial();case LoadingQuizTracker() when loading != null:
return loading();case SuccessQuizTracker() when success != null:
return success(_that.students);case ErrorQuizTracker() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<QuizTrackerItem> students)  success,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case InitialQuizTracker():
return initial();case LoadingQuizTracker():
return loading();case SuccessQuizTracker():
return success(_that.students);case ErrorQuizTracker():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<QuizTrackerItem> students)?  success,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case InitialQuizTracker() when initial != null:
return initial();case LoadingQuizTracker() when loading != null:
return loading();case SuccessQuizTracker() when success != null:
return success(_that.students);case ErrorQuizTracker() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class InitialQuizTracker implements QuizTrackerState {
  const InitialQuizTracker();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InitialQuizTracker);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'QuizTrackerState.initial()';
}


}




/// @nodoc


class LoadingQuizTracker implements QuizTrackerState {
  const LoadingQuizTracker();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingQuizTracker);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'QuizTrackerState.loading()';
}


}




/// @nodoc


class SuccessQuizTracker implements QuizTrackerState {
  const SuccessQuizTracker(final  List<QuizTrackerItem> students): _students = students;
  

 final  List<QuizTrackerItem> _students;
 List<QuizTrackerItem> get students {
  if (_students is EqualUnmodifiableListView) return _students;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_students);
}


/// Create a copy of QuizTrackerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessQuizTrackerCopyWith<SuccessQuizTracker> get copyWith => _$SuccessQuizTrackerCopyWithImpl<SuccessQuizTracker>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessQuizTracker&&const DeepCollectionEquality().equals(other._students, _students));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_students));

@override
String toString() {
  return 'QuizTrackerState.success(students: $students)';
}


}

/// @nodoc
abstract mixin class $SuccessQuizTrackerCopyWith<$Res> implements $QuizTrackerStateCopyWith<$Res> {
  factory $SuccessQuizTrackerCopyWith(SuccessQuizTracker value, $Res Function(SuccessQuizTracker) _then) = _$SuccessQuizTrackerCopyWithImpl;
@useResult
$Res call({
 List<QuizTrackerItem> students
});




}
/// @nodoc
class _$SuccessQuizTrackerCopyWithImpl<$Res>
    implements $SuccessQuizTrackerCopyWith<$Res> {
  _$SuccessQuizTrackerCopyWithImpl(this._self, this._then);

  final SuccessQuizTracker _self;
  final $Res Function(SuccessQuizTracker) _then;

/// Create a copy of QuizTrackerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? students = null,}) {
  return _then(SuccessQuizTracker(
null == students ? _self._students : students // ignore: cast_nullable_to_non_nullable
as List<QuizTrackerItem>,
  ));
}


}

/// @nodoc


class ErrorQuizTracker implements QuizTrackerState {
  const ErrorQuizTracker({required this.message});
  

 final  String message;

/// Create a copy of QuizTrackerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorQuizTrackerCopyWith<ErrorQuizTracker> get copyWith => _$ErrorQuizTrackerCopyWithImpl<ErrorQuizTracker>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorQuizTracker&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'QuizTrackerState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorQuizTrackerCopyWith<$Res> implements $QuizTrackerStateCopyWith<$Res> {
  factory $ErrorQuizTrackerCopyWith(ErrorQuizTracker value, $Res Function(ErrorQuizTracker) _then) = _$ErrorQuizTrackerCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorQuizTrackerCopyWithImpl<$Res>
    implements $ErrorQuizTrackerCopyWith<$Res> {
  _$ErrorQuizTrackerCopyWithImpl(this._self, this._then);

  final ErrorQuizTracker _self;
  final $Res Function(ErrorQuizTracker) _then;

/// Create a copy of QuizTrackerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorQuizTracker(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
