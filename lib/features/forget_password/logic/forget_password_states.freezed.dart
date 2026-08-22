// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'forget_password_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ForgetPasswordStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ForgetPasswordStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ForgetPasswordStates<$T>()';
}


}

/// @nodoc
class $ForgetPasswordStatesCopyWith<T,$Res>  {
$ForgetPasswordStatesCopyWith(ForgetPasswordStates<T> _, $Res Function(ForgetPasswordStates<T>) __);
}


/// Adds pattern-matching-related methods to [ForgetPasswordStates].
extension ForgetPasswordStatesPatterns<T> on ForgetPasswordStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial<T> value)?  initial,TResult Function( Loading<T> value)?  loading,TResult Function( Loaded<T> value)?  loaded,TResult Function( EmptyInput<T> value)?  emptyInput,TResult Function( Success<T> value)?  success,TResult Function( SuccessRestPassword<T> value)?  successRestPassword,TResult Function( ValidationErrors<T> value)?  validationErrors,TResult Function( Error<T> value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case EmptyInput() when emptyInput != null:
return emptyInput(_that);case Success() when success != null:
return success(_that);case SuccessRestPassword() when successRestPassword != null:
return successRestPassword(_that);case ValidationErrors() when validationErrors != null:
return validationErrors(_that);case Error() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial<T> value)  initial,required TResult Function( Loading<T> value)  loading,required TResult Function( Loaded<T> value)  loaded,required TResult Function( EmptyInput<T> value)  emptyInput,required TResult Function( Success<T> value)  success,required TResult Function( SuccessRestPassword<T> value)  successRestPassword,required TResult Function( ValidationErrors<T> value)  validationErrors,required TResult Function( Error<T> value)  error,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case Loading():
return loading(_that);case Loaded():
return loaded(_that);case EmptyInput():
return emptyInput(_that);case Success():
return success(_that);case SuccessRestPassword():
return successRestPassword(_that);case ValidationErrors():
return validationErrors(_that);case Error():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial<T> value)?  initial,TResult? Function( Loading<T> value)?  loading,TResult? Function( Loaded<T> value)?  loaded,TResult? Function( EmptyInput<T> value)?  emptyInput,TResult? Function( Success<T> value)?  success,TResult? Function( SuccessRestPassword<T> value)?  successRestPassword,TResult? Function( ValidationErrors<T> value)?  validationErrors,TResult? Function( Error<T> value)?  error,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case EmptyInput() when emptyInput != null:
return emptyInput(_that);case Success() when success != null:
return success(_that);case SuccessRestPassword() when successRestPassword != null:
return successRestPassword(_that);case ValidationErrors() when validationErrors != null:
return validationErrors(_that);case Error() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  loaded,TResult Function()?  emptyInput,TResult Function( T data)?  success,TResult Function()?  successRestPassword,TResult Function( List<String> errors)?  validationErrors,TResult Function( ApiErrorModel message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case Loaded() when loaded != null:
return loaded();case EmptyInput() when emptyInput != null:
return emptyInput();case Success() when success != null:
return success(_that.data);case SuccessRestPassword() when successRestPassword != null:
return successRestPassword();case ValidationErrors() when validationErrors != null:
return validationErrors(_that.errors);case Error() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  loaded,required TResult Function()  emptyInput,required TResult Function( T data)  success,required TResult Function()  successRestPassword,required TResult Function( List<String> errors)  validationErrors,required TResult Function( ApiErrorModel message)  error,}) {final _that = this;
switch (_that) {
case Initial():
return initial();case Loading():
return loading();case Loaded():
return loaded();case EmptyInput():
return emptyInput();case Success():
return success(_that.data);case SuccessRestPassword():
return successRestPassword();case ValidationErrors():
return validationErrors(_that.errors);case Error():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  loaded,TResult? Function()?  emptyInput,TResult? Function( T data)?  success,TResult? Function()?  successRestPassword,TResult? Function( List<String> errors)?  validationErrors,TResult? Function( ApiErrorModel message)?  error,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case Loaded() when loaded != null:
return loaded();case EmptyInput() when emptyInput != null:
return emptyInput();case Success() when success != null:
return success(_that.data);case SuccessRestPassword() when successRestPassword != null:
return successRestPassword();case ValidationErrors() when validationErrors != null:
return validationErrors(_that.errors);case Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class Initial<T> implements ForgetPasswordStates<T> {
  const Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ForgetPasswordStates<$T>.initial()';
}


}




/// @nodoc


class Loading<T> implements ForgetPasswordStates<T> {
  const Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ForgetPasswordStates<$T>.loading()';
}


}




/// @nodoc


class Loaded<T> implements ForgetPasswordStates<T> {
  const Loaded();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loaded<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ForgetPasswordStates<$T>.loaded()';
}


}




/// @nodoc


class EmptyInput<T> implements ForgetPasswordStates<T> {
  const EmptyInput();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptyInput<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ForgetPasswordStates<$T>.emptyInput()';
}


}




/// @nodoc


class Success<T> implements ForgetPasswordStates<T> {
  const Success(this.data);
  

 final  T data;

/// Create a copy of ForgetPasswordStates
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
  return 'ForgetPasswordStates<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessCopyWith<T,$Res> implements $ForgetPasswordStatesCopyWith<T, $Res> {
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

/// Create a copy of ForgetPasswordStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(Success<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class SuccessRestPassword<T> implements ForgetPasswordStates<T> {
  const SuccessRestPassword();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessRestPassword<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ForgetPasswordStates<$T>.successRestPassword()';
}


}




/// @nodoc


class ValidationErrors<T> implements ForgetPasswordStates<T> {
  const ValidationErrors({required final  List<String> errors}): _errors = errors;
  

 final  List<String> _errors;
 List<String> get errors {
  if (_errors is EqualUnmodifiableListView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_errors);
}


/// Create a copy of ForgetPasswordStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ValidationErrorsCopyWith<T, ValidationErrors<T>> get copyWith => _$ValidationErrorsCopyWithImpl<T, ValidationErrors<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ValidationErrors<T>&&const DeepCollectionEquality().equals(other._errors, _errors));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_errors));

@override
String toString() {
  return 'ForgetPasswordStates<$T>.validationErrors(errors: $errors)';
}


}

/// @nodoc
abstract mixin class $ValidationErrorsCopyWith<T,$Res> implements $ForgetPasswordStatesCopyWith<T, $Res> {
  factory $ValidationErrorsCopyWith(ValidationErrors<T> value, $Res Function(ValidationErrors<T>) _then) = _$ValidationErrorsCopyWithImpl;
@useResult
$Res call({
 List<String> errors
});




}
/// @nodoc
class _$ValidationErrorsCopyWithImpl<T,$Res>
    implements $ValidationErrorsCopyWith<T, $Res> {
  _$ValidationErrorsCopyWithImpl(this._self, this._then);

  final ValidationErrors<T> _self;
  final $Res Function(ValidationErrors<T>) _then;

/// Create a copy of ForgetPasswordStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? errors = null,}) {
  return _then(ValidationErrors<T>(
errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class Error<T> implements ForgetPasswordStates<T> {
  const Error({required this.message});
  

 final  ApiErrorModel message;

/// Create a copy of ForgetPasswordStates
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
  return 'ForgetPasswordStates<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorCopyWith<T,$Res> implements $ForgetPasswordStatesCopyWith<T, $Res> {
  factory $ErrorCopyWith(Error<T> value, $Res Function(Error<T>) _then) = _$ErrorCopyWithImpl;
@useResult
$Res call({
 ApiErrorModel message
});




}
/// @nodoc
class _$ErrorCopyWithImpl<T,$Res>
    implements $ErrorCopyWith<T, $Res> {
  _$ErrorCopyWithImpl(this._self, this._then);

  final Error<T> _self;
  final $Res Function(Error<T>) _then;

/// Create a copy of ForgetPasswordStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(Error<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as ApiErrorModel,
  ));
}


}

// dart format on
