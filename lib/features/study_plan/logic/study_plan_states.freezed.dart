// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'study_plan_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StudyPlanStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudyPlanStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StudyPlanStates<$T>()';
}


}

/// @nodoc
class $StudyPlanStatesCopyWith<T,$Res>  {
$StudyPlanStatesCopyWith(StudyPlanStates<T> _, $Res Function(StudyPlanStates<T>) __);
}


/// Adds pattern-matching-related methods to [StudyPlanStates].
extension StudyPlanStatesPatterns<T> on StudyPlanStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InitialStudyPlan<T> value)?  initial,TResult Function( LoadingStudyPlan<T> value)?  loading,TResult Function( LoadedStudyPlan<T> value)?  loaded,TResult Function( EmptyInputStudyPlan<T> value)?  emptyInput,TResult Function( SuccessStudyPlan<T> value)?  success,TResult Function( ErrorStudyPlan<T> value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InitialStudyPlan() when initial != null:
return initial(_that);case LoadingStudyPlan() when loading != null:
return loading(_that);case LoadedStudyPlan() when loaded != null:
return loaded(_that);case EmptyInputStudyPlan() when emptyInput != null:
return emptyInput(_that);case SuccessStudyPlan() when success != null:
return success(_that);case ErrorStudyPlan() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InitialStudyPlan<T> value)  initial,required TResult Function( LoadingStudyPlan<T> value)  loading,required TResult Function( LoadedStudyPlan<T> value)  loaded,required TResult Function( EmptyInputStudyPlan<T> value)  emptyInput,required TResult Function( SuccessStudyPlan<T> value)  success,required TResult Function( ErrorStudyPlan<T> value)  error,}){
final _that = this;
switch (_that) {
case InitialStudyPlan():
return initial(_that);case LoadingStudyPlan():
return loading(_that);case LoadedStudyPlan():
return loaded(_that);case EmptyInputStudyPlan():
return emptyInput(_that);case SuccessStudyPlan():
return success(_that);case ErrorStudyPlan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InitialStudyPlan<T> value)?  initial,TResult? Function( LoadingStudyPlan<T> value)?  loading,TResult? Function( LoadedStudyPlan<T> value)?  loaded,TResult? Function( EmptyInputStudyPlan<T> value)?  emptyInput,TResult? Function( SuccessStudyPlan<T> value)?  success,TResult? Function( ErrorStudyPlan<T> value)?  error,}){
final _that = this;
switch (_that) {
case InitialStudyPlan() when initial != null:
return initial(_that);case LoadingStudyPlan() when loading != null:
return loading(_that);case LoadedStudyPlan() when loaded != null:
return loaded(_that);case EmptyInputStudyPlan() when emptyInput != null:
return emptyInput(_that);case SuccessStudyPlan() when success != null:
return success(_that);case ErrorStudyPlan() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  loaded,TResult Function()?  emptyInput,TResult Function( T data)?  success,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InitialStudyPlan() when initial != null:
return initial();case LoadingStudyPlan() when loading != null:
return loading();case LoadedStudyPlan() when loaded != null:
return loaded();case EmptyInputStudyPlan() when emptyInput != null:
return emptyInput();case SuccessStudyPlan() when success != null:
return success(_that.data);case ErrorStudyPlan() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  loaded,required TResult Function()  emptyInput,required TResult Function( T data)  success,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case InitialStudyPlan():
return initial();case LoadingStudyPlan():
return loading();case LoadedStudyPlan():
return loaded();case EmptyInputStudyPlan():
return emptyInput();case SuccessStudyPlan():
return success(_that.data);case ErrorStudyPlan():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  loaded,TResult? Function()?  emptyInput,TResult? Function( T data)?  success,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case InitialStudyPlan() when initial != null:
return initial();case LoadingStudyPlan() when loading != null:
return loading();case LoadedStudyPlan() when loaded != null:
return loaded();case EmptyInputStudyPlan() when emptyInput != null:
return emptyInput();case SuccessStudyPlan() when success != null:
return success(_that.data);case ErrorStudyPlan() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class InitialStudyPlan<T> implements StudyPlanStates<T> {
  const InitialStudyPlan();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InitialStudyPlan<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StudyPlanStates<$T>.initial()';
}


}




/// @nodoc


class LoadingStudyPlan<T> implements StudyPlanStates<T> {
  const LoadingStudyPlan();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingStudyPlan<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StudyPlanStates<$T>.loading()';
}


}




/// @nodoc


class LoadedStudyPlan<T> implements StudyPlanStates<T> {
  const LoadedStudyPlan();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadedStudyPlan<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StudyPlanStates<$T>.loaded()';
}


}




/// @nodoc


class EmptyInputStudyPlan<T> implements StudyPlanStates<T> {
  const EmptyInputStudyPlan();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptyInputStudyPlan<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StudyPlanStates<$T>.emptyInput()';
}


}




/// @nodoc


class SuccessStudyPlan<T> implements StudyPlanStates<T> {
  const SuccessStudyPlan(this.data);
  

 final  T data;

/// Create a copy of StudyPlanStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessStudyPlanCopyWith<T, SuccessStudyPlan<T>> get copyWith => _$SuccessStudyPlanCopyWithImpl<T, SuccessStudyPlan<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessStudyPlan<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'StudyPlanStates<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessStudyPlanCopyWith<T,$Res> implements $StudyPlanStatesCopyWith<T, $Res> {
  factory $SuccessStudyPlanCopyWith(SuccessStudyPlan<T> value, $Res Function(SuccessStudyPlan<T>) _then) = _$SuccessStudyPlanCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessStudyPlanCopyWithImpl<T,$Res>
    implements $SuccessStudyPlanCopyWith<T, $Res> {
  _$SuccessStudyPlanCopyWithImpl(this._self, this._then);

  final SuccessStudyPlan<T> _self;
  final $Res Function(SuccessStudyPlan<T>) _then;

/// Create a copy of StudyPlanStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessStudyPlan<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class ErrorStudyPlan<T> implements StudyPlanStates<T> {
  const ErrorStudyPlan({required this.message});
  

 final  String message;

/// Create a copy of StudyPlanStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorStudyPlanCopyWith<T, ErrorStudyPlan<T>> get copyWith => _$ErrorStudyPlanCopyWithImpl<T, ErrorStudyPlan<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorStudyPlan<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'StudyPlanStates<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorStudyPlanCopyWith<T,$Res> implements $StudyPlanStatesCopyWith<T, $Res> {
  factory $ErrorStudyPlanCopyWith(ErrorStudyPlan<T> value, $Res Function(ErrorStudyPlan<T>) _then) = _$ErrorStudyPlanCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorStudyPlanCopyWithImpl<T,$Res>
    implements $ErrorStudyPlanCopyWith<T, $Res> {
  _$ErrorStudyPlanCopyWithImpl(this._self, this._then);

  final ErrorStudyPlan<T> _self;
  final $Res Function(ErrorStudyPlan<T>) _then;

/// Create a copy of StudyPlanStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorStudyPlan<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
