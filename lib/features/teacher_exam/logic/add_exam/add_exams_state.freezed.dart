// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_exams_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddExamStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddExamStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddExamStates<$T>()';
}


}

/// @nodoc
class $AddExamStatesCopyWith<T,$Res>  {
$AddExamStatesCopyWith(AddExamStates<T> _, $Res Function(AddExamStates<T>) __);
}


/// Adds pattern-matching-related methods to [AddExamStates].
extension AddExamStatesPatterns<T> on AddExamStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InitialAddExams<T> value)?  initial,TResult Function( LoadingAddExams<T> value)?  loading,TResult Function( LoadedAddExams<T> value)?  loaded,TResult Function( SuccessAddExams<T> value)?  success,TResult Function( ErrorAddExams<T> value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InitialAddExams() when initial != null:
return initial(_that);case LoadingAddExams() when loading != null:
return loading(_that);case LoadedAddExams() when loaded != null:
return loaded(_that);case SuccessAddExams() when success != null:
return success(_that);case ErrorAddExams() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InitialAddExams<T> value)  initial,required TResult Function( LoadingAddExams<T> value)  loading,required TResult Function( LoadedAddExams<T> value)  loaded,required TResult Function( SuccessAddExams<T> value)  success,required TResult Function( ErrorAddExams<T> value)  error,}){
final _that = this;
switch (_that) {
case InitialAddExams():
return initial(_that);case LoadingAddExams():
return loading(_that);case LoadedAddExams():
return loaded(_that);case SuccessAddExams():
return success(_that);case ErrorAddExams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InitialAddExams<T> value)?  initial,TResult? Function( LoadingAddExams<T> value)?  loading,TResult? Function( LoadedAddExams<T> value)?  loaded,TResult? Function( SuccessAddExams<T> value)?  success,TResult? Function( ErrorAddExams<T> value)?  error,}){
final _that = this;
switch (_that) {
case InitialAddExams() when initial != null:
return initial(_that);case LoadingAddExams() when loading != null:
return loading(_that);case LoadedAddExams() when loaded != null:
return loaded(_that);case SuccessAddExams() when success != null:
return success(_that);case ErrorAddExams() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( T data)?  loaded,TResult Function( T data)?  success,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InitialAddExams() when initial != null:
return initial();case LoadingAddExams() when loading != null:
return loading();case LoadedAddExams() when loaded != null:
return loaded(_that.data);case SuccessAddExams() when success != null:
return success(_that.data);case ErrorAddExams() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( T data)  loaded,required TResult Function( T data)  success,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case InitialAddExams():
return initial();case LoadingAddExams():
return loading();case LoadedAddExams():
return loaded(_that.data);case SuccessAddExams():
return success(_that.data);case ErrorAddExams():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( T data)?  loaded,TResult? Function( T data)?  success,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case InitialAddExams() when initial != null:
return initial();case LoadingAddExams() when loading != null:
return loading();case LoadedAddExams() when loaded != null:
return loaded(_that.data);case SuccessAddExams() when success != null:
return success(_that.data);case ErrorAddExams() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class InitialAddExams<T> implements AddExamStates<T> {
  const InitialAddExams();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InitialAddExams<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddExamStates<$T>.initial()';
}


}




/// @nodoc


class LoadingAddExams<T> implements AddExamStates<T> {
  const LoadingAddExams();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingAddExams<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddExamStates<$T>.loading()';
}


}




/// @nodoc


class LoadedAddExams<T> implements AddExamStates<T> {
  const LoadedAddExams(this.data);
  

 final  T data;

/// Create a copy of AddExamStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadedAddExamsCopyWith<T, LoadedAddExams<T>> get copyWith => _$LoadedAddExamsCopyWithImpl<T, LoadedAddExams<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadedAddExams<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'AddExamStates<$T>.loaded(data: $data)';
}


}

/// @nodoc
abstract mixin class $LoadedAddExamsCopyWith<T,$Res> implements $AddExamStatesCopyWith<T, $Res> {
  factory $LoadedAddExamsCopyWith(LoadedAddExams<T> value, $Res Function(LoadedAddExams<T>) _then) = _$LoadedAddExamsCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$LoadedAddExamsCopyWithImpl<T,$Res>
    implements $LoadedAddExamsCopyWith<T, $Res> {
  _$LoadedAddExamsCopyWithImpl(this._self, this._then);

  final LoadedAddExams<T> _self;
  final $Res Function(LoadedAddExams<T>) _then;

/// Create a copy of AddExamStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(LoadedAddExams<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class SuccessAddExams<T> implements AddExamStates<T> {
  const SuccessAddExams(this.data);
  

 final  T data;

/// Create a copy of AddExamStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessAddExamsCopyWith<T, SuccessAddExams<T>> get copyWith => _$SuccessAddExamsCopyWithImpl<T, SuccessAddExams<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessAddExams<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'AddExamStates<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessAddExamsCopyWith<T,$Res> implements $AddExamStatesCopyWith<T, $Res> {
  factory $SuccessAddExamsCopyWith(SuccessAddExams<T> value, $Res Function(SuccessAddExams<T>) _then) = _$SuccessAddExamsCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessAddExamsCopyWithImpl<T,$Res>
    implements $SuccessAddExamsCopyWith<T, $Res> {
  _$SuccessAddExamsCopyWithImpl(this._self, this._then);

  final SuccessAddExams<T> _self;
  final $Res Function(SuccessAddExams<T>) _then;

/// Create a copy of AddExamStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessAddExams<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class ErrorAddExams<T> implements AddExamStates<T> {
  const ErrorAddExams({required this.message});
  

 final  String message;

/// Create a copy of AddExamStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorAddExamsCopyWith<T, ErrorAddExams<T>> get copyWith => _$ErrorAddExamsCopyWithImpl<T, ErrorAddExams<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorAddExams<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AddExamStates<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorAddExamsCopyWith<T,$Res> implements $AddExamStatesCopyWith<T, $Res> {
  factory $ErrorAddExamsCopyWith(ErrorAddExams<T> value, $Res Function(ErrorAddExams<T>) _then) = _$ErrorAddExamsCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorAddExamsCopyWithImpl<T,$Res>
    implements $ErrorAddExamsCopyWith<T, $Res> {
  _$ErrorAddExamsCopyWithImpl(this._self, this._then);

  final ErrorAddExams<T> _self;
  final $Res Function(ErrorAddExams<T>) _then;

/// Create a copy of AddExamStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorAddExams<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
