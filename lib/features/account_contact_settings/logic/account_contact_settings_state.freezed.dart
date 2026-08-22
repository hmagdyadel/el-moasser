// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'account_contact_settings_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AccountContactSettingsState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountContactSettingsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AccountContactSettingsState()';
}


}

/// @nodoc
class $AccountContactSettingsStateCopyWith<$Res>  {
$AccountContactSettingsStateCopyWith(AccountContactSettingsState _, $Res Function(AccountContactSettingsState) __);
}


/// Adds pattern-matching-related methods to [AccountContactSettingsState].
extension AccountContactSettingsStatePatterns on AccountContactSettingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( Loading value)?  loading,TResult Function( Loaded value)?  loaded,TResult Function( EmptyInput value)?  emptyInput,TResult Function( InvalidInput value)?  invalidInput,TResult Function( ValidationErrors value)?  validationErrors,TResult Function( PasswordVerified value)?  passwordVerified,TResult Function( OtpSent value)?  otpSent,TResult Function( Success value)?  success,TResult Function( Error value)?  error,TResult Function( OtpSkipped value)?  otpSkipped,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case EmptyInput() when emptyInput != null:
return emptyInput(_that);case InvalidInput() when invalidInput != null:
return invalidInput(_that);case ValidationErrors() when validationErrors != null:
return validationErrors(_that);case PasswordVerified() when passwordVerified != null:
return passwordVerified(_that);case OtpSent() when otpSent != null:
return otpSent(_that);case Success() when success != null:
return success(_that);case Error() when error != null:
return error(_that);case OtpSkipped() when otpSkipped != null:
return otpSkipped(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( Loading value)  loading,required TResult Function( Loaded value)  loaded,required TResult Function( EmptyInput value)  emptyInput,required TResult Function( InvalidInput value)  invalidInput,required TResult Function( ValidationErrors value)  validationErrors,required TResult Function( PasswordVerified value)  passwordVerified,required TResult Function( OtpSent value)  otpSent,required TResult Function( Success value)  success,required TResult Function( Error value)  error,required TResult Function( OtpSkipped value)  otpSkipped,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case Loading():
return loading(_that);case Loaded():
return loaded(_that);case EmptyInput():
return emptyInput(_that);case InvalidInput():
return invalidInput(_that);case ValidationErrors():
return validationErrors(_that);case PasswordVerified():
return passwordVerified(_that);case OtpSent():
return otpSent(_that);case Success():
return success(_that);case Error():
return error(_that);case OtpSkipped():
return otpSkipped(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( Loading value)?  loading,TResult? Function( Loaded value)?  loaded,TResult? Function( EmptyInput value)?  emptyInput,TResult? Function( InvalidInput value)?  invalidInput,TResult? Function( ValidationErrors value)?  validationErrors,TResult? Function( PasswordVerified value)?  passwordVerified,TResult? Function( OtpSent value)?  otpSent,TResult? Function( Success value)?  success,TResult? Function( Error value)?  error,TResult? Function( OtpSkipped value)?  otpSkipped,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case EmptyInput() when emptyInput != null:
return emptyInput(_that);case InvalidInput() when invalidInput != null:
return invalidInput(_that);case ValidationErrors() when validationErrors != null:
return validationErrors(_that);case PasswordVerified() when passwordVerified != null:
return passwordVerified(_that);case OtpSent() when otpSent != null:
return otpSent(_that);case Success() when success != null:
return success(_that);case Error() when error != null:
return error(_that);case OtpSkipped() when otpSkipped != null:
return otpSkipped(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  loaded,TResult Function()?  emptyInput,TResult Function( String message)?  invalidInput,TResult Function( List<String> errors)?  validationErrors,TResult Function()?  passwordVerified,TResult Function()?  otpSent,TResult Function( SuccessScreenArguments args)?  success,TResult Function( String message,  Map<String, List<String>>? fieldErrors)?  error,TResult Function()?  otpSkipped,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case Loaded() when loaded != null:
return loaded();case EmptyInput() when emptyInput != null:
return emptyInput();case InvalidInput() when invalidInput != null:
return invalidInput(_that.message);case ValidationErrors() when validationErrors != null:
return validationErrors(_that.errors);case PasswordVerified() when passwordVerified != null:
return passwordVerified();case OtpSent() when otpSent != null:
return otpSent();case Success() when success != null:
return success(_that.args);case Error() when error != null:
return error(_that.message,_that.fieldErrors);case OtpSkipped() when otpSkipped != null:
return otpSkipped();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  loaded,required TResult Function()  emptyInput,required TResult Function( String message)  invalidInput,required TResult Function( List<String> errors)  validationErrors,required TResult Function()  passwordVerified,required TResult Function()  otpSent,required TResult Function( SuccessScreenArguments args)  success,required TResult Function( String message,  Map<String, List<String>>? fieldErrors)  error,required TResult Function()  otpSkipped,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case Loading():
return loading();case Loaded():
return loaded();case EmptyInput():
return emptyInput();case InvalidInput():
return invalidInput(_that.message);case ValidationErrors():
return validationErrors(_that.errors);case PasswordVerified():
return passwordVerified();case OtpSent():
return otpSent();case Success():
return success(_that.args);case Error():
return error(_that.message,_that.fieldErrors);case OtpSkipped():
return otpSkipped();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  loaded,TResult? Function()?  emptyInput,TResult? Function( String message)?  invalidInput,TResult? Function( List<String> errors)?  validationErrors,TResult? Function()?  passwordVerified,TResult? Function()?  otpSent,TResult? Function( SuccessScreenArguments args)?  success,TResult? Function( String message,  Map<String, List<String>>? fieldErrors)?  error,TResult? Function()?  otpSkipped,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case Loaded() when loaded != null:
return loaded();case EmptyInput() when emptyInput != null:
return emptyInput();case InvalidInput() when invalidInput != null:
return invalidInput(_that.message);case ValidationErrors() when validationErrors != null:
return validationErrors(_that.errors);case PasswordVerified() when passwordVerified != null:
return passwordVerified();case OtpSent() when otpSent != null:
return otpSent();case Success() when success != null:
return success(_that.args);case Error() when error != null:
return error(_that.message,_that.fieldErrors);case OtpSkipped() when otpSkipped != null:
return otpSkipped();case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements AccountContactSettingsState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AccountContactSettingsState.initial()';
}


}




/// @nodoc


class Loading implements AccountContactSettingsState {
  const Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AccountContactSettingsState.loading()';
}


}




/// @nodoc


class Loaded implements AccountContactSettingsState {
  const Loaded();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loaded);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AccountContactSettingsState.loaded()';
}


}




/// @nodoc


class EmptyInput implements AccountContactSettingsState {
  const EmptyInput();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptyInput);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AccountContactSettingsState.emptyInput()';
}


}




/// @nodoc


class InvalidInput implements AccountContactSettingsState {
  const InvalidInput({required this.message});
  

 final  String message;

/// Create a copy of AccountContactSettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvalidInputCopyWith<InvalidInput> get copyWith => _$InvalidInputCopyWithImpl<InvalidInput>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvalidInput&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AccountContactSettingsState.invalidInput(message: $message)';
}


}

/// @nodoc
abstract mixin class $InvalidInputCopyWith<$Res> implements $AccountContactSettingsStateCopyWith<$Res> {
  factory $InvalidInputCopyWith(InvalidInput value, $Res Function(InvalidInput) _then) = _$InvalidInputCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$InvalidInputCopyWithImpl<$Res>
    implements $InvalidInputCopyWith<$Res> {
  _$InvalidInputCopyWithImpl(this._self, this._then);

  final InvalidInput _self;
  final $Res Function(InvalidInput) _then;

/// Create a copy of AccountContactSettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(InvalidInput(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ValidationErrors implements AccountContactSettingsState {
  const ValidationErrors({required final  List<String> errors}): _errors = errors;
  

 final  List<String> _errors;
 List<String> get errors {
  if (_errors is EqualUnmodifiableListView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_errors);
}


/// Create a copy of AccountContactSettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ValidationErrorsCopyWith<ValidationErrors> get copyWith => _$ValidationErrorsCopyWithImpl<ValidationErrors>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ValidationErrors&&const DeepCollectionEquality().equals(other._errors, _errors));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_errors));

@override
String toString() {
  return 'AccountContactSettingsState.validationErrors(errors: $errors)';
}


}

/// @nodoc
abstract mixin class $ValidationErrorsCopyWith<$Res> implements $AccountContactSettingsStateCopyWith<$Res> {
  factory $ValidationErrorsCopyWith(ValidationErrors value, $Res Function(ValidationErrors) _then) = _$ValidationErrorsCopyWithImpl;
@useResult
$Res call({
 List<String> errors
});




}
/// @nodoc
class _$ValidationErrorsCopyWithImpl<$Res>
    implements $ValidationErrorsCopyWith<$Res> {
  _$ValidationErrorsCopyWithImpl(this._self, this._then);

  final ValidationErrors _self;
  final $Res Function(ValidationErrors) _then;

/// Create a copy of AccountContactSettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? errors = null,}) {
  return _then(ValidationErrors(
errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class PasswordVerified implements AccountContactSettingsState {
  const PasswordVerified();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PasswordVerified);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AccountContactSettingsState.passwordVerified()';
}


}




/// @nodoc


class OtpSent implements AccountContactSettingsState {
  const OtpSent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OtpSent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AccountContactSettingsState.otpSent()';
}


}




/// @nodoc


class Success implements AccountContactSettingsState {
  const Success(this.args);
  

 final  SuccessScreenArguments args;

/// Create a copy of AccountContactSettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessCopyWith<Success> get copyWith => _$SuccessCopyWithImpl<Success>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Success&&(identical(other.args, args) || other.args == args));
}


@override
int get hashCode => Object.hash(runtimeType,args);

@override
String toString() {
  return 'AccountContactSettingsState.success(args: $args)';
}


}

/// @nodoc
abstract mixin class $SuccessCopyWith<$Res> implements $AccountContactSettingsStateCopyWith<$Res> {
  factory $SuccessCopyWith(Success value, $Res Function(Success) _then) = _$SuccessCopyWithImpl;
@useResult
$Res call({
 SuccessScreenArguments args
});




}
/// @nodoc
class _$SuccessCopyWithImpl<$Res>
    implements $SuccessCopyWith<$Res> {
  _$SuccessCopyWithImpl(this._self, this._then);

  final Success _self;
  final $Res Function(Success) _then;

/// Create a copy of AccountContactSettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? args = null,}) {
  return _then(Success(
null == args ? _self.args : args // ignore: cast_nullable_to_non_nullable
as SuccessScreenArguments,
  ));
}


}

/// @nodoc


class Error implements AccountContactSettingsState {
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


/// Create a copy of AccountContactSettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorCopyWith<Error> get copyWith => _$ErrorCopyWithImpl<Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Error&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other._fieldErrors, _fieldErrors));
}


@override
int get hashCode => Object.hash(runtimeType,message,const DeepCollectionEquality().hash(_fieldErrors));

@override
String toString() {
  return 'AccountContactSettingsState.error(message: $message, fieldErrors: $fieldErrors)';
}


}

/// @nodoc
abstract mixin class $ErrorCopyWith<$Res> implements $AccountContactSettingsStateCopyWith<$Res> {
  factory $ErrorCopyWith(Error value, $Res Function(Error) _then) = _$ErrorCopyWithImpl;
@useResult
$Res call({
 String message, Map<String, List<String>>? fieldErrors
});




}
/// @nodoc
class _$ErrorCopyWithImpl<$Res>
    implements $ErrorCopyWith<$Res> {
  _$ErrorCopyWithImpl(this._self, this._then);

  final Error _self;
  final $Res Function(Error) _then;

/// Create a copy of AccountContactSettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,Object? fieldErrors = freezed,}) {
  return _then(Error(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,fieldErrors: freezed == fieldErrors ? _self._fieldErrors : fieldErrors // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>?,
  ));
}


}

/// @nodoc


class OtpSkipped implements AccountContactSettingsState {
  const OtpSkipped();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OtpSkipped);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AccountContactSettingsState.otpSkipped()';
}


}




// dart format on
