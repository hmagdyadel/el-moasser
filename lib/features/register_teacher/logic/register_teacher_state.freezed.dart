// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'register_teacher_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RegisterTeacherState<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterTeacherState<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RegisterTeacherState<$T>()';
}


}

/// @nodoc
class $RegisterTeacherStateCopyWith<T,$Res>  {
$RegisterTeacherStateCopyWith(RegisterTeacherState<T> _, $Res Function(RegisterTeacherState<T>) __);
}


/// Adds pattern-matching-related methods to [RegisterTeacherState].
extension RegisterTeacherStatePatterns<T> on RegisterTeacherState<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial<T> value)?  initial,TResult Function( Loading<T> value)?  loading,TResult Function( ValidationErrors<T> value)?  validationErrors,TResult Function( EmptyInput<T> value)?  emptyInput,TResult Function( Loaded<T> value)?  loaded,TResult Function( SuccessRegister<T> value)?  successRegister,TResult Function( Error<T> value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case ValidationErrors() when validationErrors != null:
return validationErrors(_that);case EmptyInput() when emptyInput != null:
return emptyInput(_that);case Loaded() when loaded != null:
return loaded(_that);case SuccessRegister() when successRegister != null:
return successRegister(_that);case Error() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial<T> value)  initial,required TResult Function( Loading<T> value)  loading,required TResult Function( ValidationErrors<T> value)  validationErrors,required TResult Function( EmptyInput<T> value)  emptyInput,required TResult Function( Loaded<T> value)  loaded,required TResult Function( SuccessRegister<T> value)  successRegister,required TResult Function( Error<T> value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case Loading():
return loading(_that);case ValidationErrors():
return validationErrors(_that);case EmptyInput():
return emptyInput(_that);case Loaded():
return loaded(_that);case SuccessRegister():
return successRegister(_that);case Error():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial<T> value)?  initial,TResult? Function( Loading<T> value)?  loading,TResult? Function( ValidationErrors<T> value)?  validationErrors,TResult? Function( EmptyInput<T> value)?  emptyInput,TResult? Function( Loaded<T> value)?  loaded,TResult? Function( SuccessRegister<T> value)?  successRegister,TResult? Function( Error<T> value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case ValidationErrors() when validationErrors != null:
return validationErrors(_that);case EmptyInput() when emptyInput != null:
return emptyInput(_that);case Loaded() when loaded != null:
return loaded(_that);case SuccessRegister() when successRegister != null:
return successRegister(_that);case Error() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<String> errors)?  validationErrors,TResult Function()?  emptyInput,TResult Function( T? data)?  loaded,TResult Function( T data)?  successRegister,TResult Function( String message,  Map<String, List<String>>? fieldErrors)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case ValidationErrors() when validationErrors != null:
return validationErrors(_that.errors);case EmptyInput() when emptyInput != null:
return emptyInput();case Loaded() when loaded != null:
return loaded(_that.data);case SuccessRegister() when successRegister != null:
return successRegister(_that.data);case Error() when error != null:
return error(_that.message,_that.fieldErrors);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<String> errors)  validationErrors,required TResult Function()  emptyInput,required TResult Function( T? data)  loaded,required TResult Function( T data)  successRegister,required TResult Function( String message,  Map<String, List<String>>? fieldErrors)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case Loading():
return loading();case ValidationErrors():
return validationErrors(_that.errors);case EmptyInput():
return emptyInput();case Loaded():
return loaded(_that.data);case SuccessRegister():
return successRegister(_that.data);case Error():
return error(_that.message,_that.fieldErrors);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<String> errors)?  validationErrors,TResult? Function()?  emptyInput,TResult? Function( T? data)?  loaded,TResult? Function( T data)?  successRegister,TResult? Function( String message,  Map<String, List<String>>? fieldErrors)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case ValidationErrors() when validationErrors != null:
return validationErrors(_that.errors);case EmptyInput() when emptyInput != null:
return emptyInput();case Loaded() when loaded != null:
return loaded(_that.data);case SuccessRegister() when successRegister != null:
return successRegister(_that.data);case Error() when error != null:
return error(_that.message,_that.fieldErrors);case _:
  return null;

}
}

}

/// @nodoc


class _Initial<T> implements RegisterTeacherState<T> {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RegisterTeacherState<$T>.initial()';
}


}




/// @nodoc


class Loading<T> implements RegisterTeacherState<T> {
  const Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RegisterTeacherState<$T>.loading()';
}


}




/// @nodoc


class ValidationErrors<T> implements RegisterTeacherState<T> {
  const ValidationErrors({required final  List<String> errors}): _errors = errors;
  

 final  List<String> _errors;
 List<String> get errors {
  if (_errors is EqualUnmodifiableListView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_errors);
}


/// Create a copy of RegisterTeacherState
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
  return 'RegisterTeacherState<$T>.validationErrors(errors: $errors)';
}


}

/// @nodoc
abstract mixin class $ValidationErrorsCopyWith<T,$Res> implements $RegisterTeacherStateCopyWith<T, $Res> {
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

/// Create a copy of RegisterTeacherState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? errors = null,}) {
  return _then(ValidationErrors<T>(
errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class EmptyInput<T> implements RegisterTeacherState<T> {
  const EmptyInput();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptyInput<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RegisterTeacherState<$T>.emptyInput()';
}


}




/// @nodoc


class Loaded<T> implements RegisterTeacherState<T> {
  const Loaded({this.data});
  

 final  T? data;

/// Create a copy of RegisterTeacherState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadedCopyWith<T, Loaded<T>> get copyWith => _$LoadedCopyWithImpl<T, Loaded<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loaded<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'RegisterTeacherState<$T>.loaded(data: $data)';
}


}

/// @nodoc
abstract mixin class $LoadedCopyWith<T,$Res> implements $RegisterTeacherStateCopyWith<T, $Res> {
  factory $LoadedCopyWith(Loaded<T> value, $Res Function(Loaded<T>) _then) = _$LoadedCopyWithImpl;
@useResult
$Res call({
 T? data
});




}
/// @nodoc
class _$LoadedCopyWithImpl<T,$Res>
    implements $LoadedCopyWith<T, $Res> {
  _$LoadedCopyWithImpl(this._self, this._then);

  final Loaded<T> _self;
  final $Res Function(Loaded<T>) _then;

/// Create a copy of RegisterTeacherState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(Loaded<T>(
data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T?,
  ));
}


}

/// @nodoc


class SuccessRegister<T> implements RegisterTeacherState<T> {
  const SuccessRegister(this.data);
  

 final  T data;

/// Create a copy of RegisterTeacherState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessRegisterCopyWith<T, SuccessRegister<T>> get copyWith => _$SuccessRegisterCopyWithImpl<T, SuccessRegister<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessRegister<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'RegisterTeacherState<$T>.successRegister(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessRegisterCopyWith<T,$Res> implements $RegisterTeacherStateCopyWith<T, $Res> {
  factory $SuccessRegisterCopyWith(SuccessRegister<T> value, $Res Function(SuccessRegister<T>) _then) = _$SuccessRegisterCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessRegisterCopyWithImpl<T,$Res>
    implements $SuccessRegisterCopyWith<T, $Res> {
  _$SuccessRegisterCopyWithImpl(this._self, this._then);

  final SuccessRegister<T> _self;
  final $Res Function(SuccessRegister<T>) _then;

/// Create a copy of RegisterTeacherState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessRegister<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class Error<T> implements RegisterTeacherState<T> {
  const Error({required this.message, final  Map<String, List<String>>? fieldErrors}): _fieldErrors = fieldErrors;
  

 final  String message;
 final  Map<String, List<String>>? _fieldErrors;
 Map<String, List<String>>? get fieldErrors {
  final value = _fieldErrors;
  if (value == null) return null;
  if (_fieldErrors is EqualUnmodifiableMapView) return _fieldErrors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of RegisterTeacherState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorCopyWith<T, Error<T>> get copyWith => _$ErrorCopyWithImpl<T, Error<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Error<T>&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other._fieldErrors, _fieldErrors));
}


@override
int get hashCode => Object.hash(runtimeType,message,const DeepCollectionEquality().hash(_fieldErrors));

@override
String toString() {
  return 'RegisterTeacherState<$T>.error(message: $message, fieldErrors: $fieldErrors)';
}


}

/// @nodoc
abstract mixin class $ErrorCopyWith<T,$Res> implements $RegisterTeacherStateCopyWith<T, $Res> {
  factory $ErrorCopyWith(Error<T> value, $Res Function(Error<T>) _then) = _$ErrorCopyWithImpl;
@useResult
$Res call({
 String message, Map<String, List<String>>? fieldErrors
});




}
/// @nodoc
class _$ErrorCopyWithImpl<T,$Res>
    implements $ErrorCopyWith<T, $Res> {
  _$ErrorCopyWithImpl(this._self, this._then);

  final Error<T> _self;
  final $Res Function(Error<T>) _then;

/// Create a copy of RegisterTeacherState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,Object? fieldErrors = freezed,}) {
  return _then(Error<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,fieldErrors: freezed == fieldErrors ? _self._fieldErrors : fieldErrors // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>?,
  ));
}


}

// dart format on
