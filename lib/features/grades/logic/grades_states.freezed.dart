// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'grades_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GradesStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GradesStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GradesStates<$T>()';
}


}

/// @nodoc
class $GradesStatesCopyWith<T,$Res>  {
$GradesStatesCopyWith(GradesStates<T> _, $Res Function(GradesStates<T>) __);
}


/// Adds pattern-matching-related methods to [GradesStates].
extension GradesStatesPatterns<T> on GradesStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InitialGrades<T> value)?  initialGrades,TResult Function( LoadingGrades<T> value)?  loadingGrades,TResult Function( LoadedGrades<T> value)?  loadedGrades,TResult Function( EmptyInputGrades<T> value)?  emptyInputGrades,TResult Function( SuccessGrades<T> value)?  successGrades,TResult Function( ErrorGrades<T> value)?  errorGrades,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InitialGrades() when initialGrades != null:
return initialGrades(_that);case LoadingGrades() when loadingGrades != null:
return loadingGrades(_that);case LoadedGrades() when loadedGrades != null:
return loadedGrades(_that);case EmptyInputGrades() when emptyInputGrades != null:
return emptyInputGrades(_that);case SuccessGrades() when successGrades != null:
return successGrades(_that);case ErrorGrades() when errorGrades != null:
return errorGrades(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InitialGrades<T> value)  initialGrades,required TResult Function( LoadingGrades<T> value)  loadingGrades,required TResult Function( LoadedGrades<T> value)  loadedGrades,required TResult Function( EmptyInputGrades<T> value)  emptyInputGrades,required TResult Function( SuccessGrades<T> value)  successGrades,required TResult Function( ErrorGrades<T> value)  errorGrades,}){
final _that = this;
switch (_that) {
case InitialGrades():
return initialGrades(_that);case LoadingGrades():
return loadingGrades(_that);case LoadedGrades():
return loadedGrades(_that);case EmptyInputGrades():
return emptyInputGrades(_that);case SuccessGrades():
return successGrades(_that);case ErrorGrades():
return errorGrades(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InitialGrades<T> value)?  initialGrades,TResult? Function( LoadingGrades<T> value)?  loadingGrades,TResult? Function( LoadedGrades<T> value)?  loadedGrades,TResult? Function( EmptyInputGrades<T> value)?  emptyInputGrades,TResult? Function( SuccessGrades<T> value)?  successGrades,TResult? Function( ErrorGrades<T> value)?  errorGrades,}){
final _that = this;
switch (_that) {
case InitialGrades() when initialGrades != null:
return initialGrades(_that);case LoadingGrades() when loadingGrades != null:
return loadingGrades(_that);case LoadedGrades() when loadedGrades != null:
return loadedGrades(_that);case EmptyInputGrades() when emptyInputGrades != null:
return emptyInputGrades(_that);case SuccessGrades() when successGrades != null:
return successGrades(_that);case ErrorGrades() when errorGrades != null:
return errorGrades(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initialGrades,TResult Function()?  loadingGrades,TResult Function()?  loadedGrades,TResult Function()?  emptyInputGrades,TResult Function( T data)?  successGrades,TResult Function( String message)?  errorGrades,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InitialGrades() when initialGrades != null:
return initialGrades();case LoadingGrades() when loadingGrades != null:
return loadingGrades();case LoadedGrades() when loadedGrades != null:
return loadedGrades();case EmptyInputGrades() when emptyInputGrades != null:
return emptyInputGrades();case SuccessGrades() when successGrades != null:
return successGrades(_that.data);case ErrorGrades() when errorGrades != null:
return errorGrades(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initialGrades,required TResult Function()  loadingGrades,required TResult Function()  loadedGrades,required TResult Function()  emptyInputGrades,required TResult Function( T data)  successGrades,required TResult Function( String message)  errorGrades,}) {final _that = this;
switch (_that) {
case InitialGrades():
return initialGrades();case LoadingGrades():
return loadingGrades();case LoadedGrades():
return loadedGrades();case EmptyInputGrades():
return emptyInputGrades();case SuccessGrades():
return successGrades(_that.data);case ErrorGrades():
return errorGrades(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initialGrades,TResult? Function()?  loadingGrades,TResult? Function()?  loadedGrades,TResult? Function()?  emptyInputGrades,TResult? Function( T data)?  successGrades,TResult? Function( String message)?  errorGrades,}) {final _that = this;
switch (_that) {
case InitialGrades() when initialGrades != null:
return initialGrades();case LoadingGrades() when loadingGrades != null:
return loadingGrades();case LoadedGrades() when loadedGrades != null:
return loadedGrades();case EmptyInputGrades() when emptyInputGrades != null:
return emptyInputGrades();case SuccessGrades() when successGrades != null:
return successGrades(_that.data);case ErrorGrades() when errorGrades != null:
return errorGrades(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class InitialGrades<T> implements GradesStates<T> {
  const InitialGrades();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InitialGrades<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GradesStates<$T>.initialGrades()';
}


}




/// @nodoc


class LoadingGrades<T> implements GradesStates<T> {
  const LoadingGrades();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingGrades<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GradesStates<$T>.loadingGrades()';
}


}




/// @nodoc


class LoadedGrades<T> implements GradesStates<T> {
  const LoadedGrades();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadedGrades<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GradesStates<$T>.loadedGrades()';
}


}




/// @nodoc


class EmptyInputGrades<T> implements GradesStates<T> {
  const EmptyInputGrades();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptyInputGrades<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GradesStates<$T>.emptyInputGrades()';
}


}




/// @nodoc


class SuccessGrades<T> implements GradesStates<T> {
  const SuccessGrades(this.data);
  

 final  T data;

/// Create a copy of GradesStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessGradesCopyWith<T, SuccessGrades<T>> get copyWith => _$SuccessGradesCopyWithImpl<T, SuccessGrades<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessGrades<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'GradesStates<$T>.successGrades(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessGradesCopyWith<T,$Res> implements $GradesStatesCopyWith<T, $Res> {
  factory $SuccessGradesCopyWith(SuccessGrades<T> value, $Res Function(SuccessGrades<T>) _then) = _$SuccessGradesCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessGradesCopyWithImpl<T,$Res>
    implements $SuccessGradesCopyWith<T, $Res> {
  _$SuccessGradesCopyWithImpl(this._self, this._then);

  final SuccessGrades<T> _self;
  final $Res Function(SuccessGrades<T>) _then;

/// Create a copy of GradesStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessGrades<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class ErrorGrades<T> implements GradesStates<T> {
  const ErrorGrades({required this.message});
  

 final  String message;

/// Create a copy of GradesStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorGradesCopyWith<T, ErrorGrades<T>> get copyWith => _$ErrorGradesCopyWithImpl<T, ErrorGrades<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorGrades<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'GradesStates<$T>.errorGrades(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorGradesCopyWith<T,$Res> implements $GradesStatesCopyWith<T, $Res> {
  factory $ErrorGradesCopyWith(ErrorGrades<T> value, $Res Function(ErrorGrades<T>) _then) = _$ErrorGradesCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorGradesCopyWithImpl<T,$Res>
    implements $ErrorGradesCopyWith<T, $Res> {
  _$ErrorGradesCopyWithImpl(this._self, this._then);

  final ErrorGrades<T> _self;
  final $Res Function(ErrorGrades<T>) _then;

/// Create a copy of GradesStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorGrades<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
