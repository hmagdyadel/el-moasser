// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoginState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginState()';
}


}

/// @nodoc
class $LoginStateCopyWith<$Res>  {
$LoginStateCopyWith(LoginState _, $Res Function(LoginState) __);
}


/// Adds pattern-matching-related methods to [LoginState].
extension LoginStatePatterns on LoginState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( LoadingLogin value)?  loading,TResult Function( EmptyInputLogin value)?  emptyInput,TResult Function( SuccessLogin value)?  success,TResult Function( ErrorLogin value)?  error,TResult Function( TextChangedLogin value)?  textChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case LoadingLogin() when loading != null:
return loading(_that);case EmptyInputLogin() when emptyInput != null:
return emptyInput(_that);case SuccessLogin() when success != null:
return success(_that);case ErrorLogin() when error != null:
return error(_that);case TextChangedLogin() when textChanged != null:
return textChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( LoadingLogin value)  loading,required TResult Function( EmptyInputLogin value)  emptyInput,required TResult Function( SuccessLogin value)  success,required TResult Function( ErrorLogin value)  error,required TResult Function( TextChangedLogin value)  textChanged,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case LoadingLogin():
return loading(_that);case EmptyInputLogin():
return emptyInput(_that);case SuccessLogin():
return success(_that);case ErrorLogin():
return error(_that);case TextChangedLogin():
return textChanged(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( LoadingLogin value)?  loading,TResult? Function( EmptyInputLogin value)?  emptyInput,TResult? Function( SuccessLogin value)?  success,TResult? Function( ErrorLogin value)?  error,TResult? Function( TextChangedLogin value)?  textChanged,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case LoadingLogin() when loading != null:
return loading(_that);case EmptyInputLogin() when emptyInput != null:
return emptyInput(_that);case SuccessLogin() when success != null:
return success(_that);case ErrorLogin() when error != null:
return error(_that);case TextChangedLogin() when textChanged != null:
return textChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  emptyInput,TResult Function( dynamic data)?  success,TResult Function( ApiErrorModel error)?  error,TResult Function()?  textChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case LoadingLogin() when loading != null:
return loading();case EmptyInputLogin() when emptyInput != null:
return emptyInput();case SuccessLogin() when success != null:
return success(_that.data);case ErrorLogin() when error != null:
return error(_that.error);case TextChangedLogin() when textChanged != null:
return textChanged();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  emptyInput,required TResult Function( dynamic data)  success,required TResult Function( ApiErrorModel error)  error,required TResult Function()  textChanged,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case LoadingLogin():
return loading();case EmptyInputLogin():
return emptyInput();case SuccessLogin():
return success(_that.data);case ErrorLogin():
return error(_that.error);case TextChangedLogin():
return textChanged();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  emptyInput,TResult? Function( dynamic data)?  success,TResult? Function( ApiErrorModel error)?  error,TResult? Function()?  textChanged,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case LoadingLogin() when loading != null:
return loading();case EmptyInputLogin() when emptyInput != null:
return emptyInput();case SuccessLogin() when success != null:
return success(_that.data);case ErrorLogin() when error != null:
return error(_that.error);case TextChangedLogin() when textChanged != null:
return textChanged();case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements LoginState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginState.initial()';
}


}




/// @nodoc


class LoadingLogin implements LoginState {
  const LoadingLogin();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingLogin);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginState.loading()';
}


}




/// @nodoc


class EmptyInputLogin implements LoginState {
  const EmptyInputLogin();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptyInputLogin);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginState.emptyInput()';
}


}




/// @nodoc


class SuccessLogin implements LoginState {
  const SuccessLogin(this.data);
  

 final  dynamic data;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessLoginCopyWith<SuccessLogin> get copyWith => _$SuccessLoginCopyWithImpl<SuccessLogin>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessLogin&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'LoginState.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessLoginCopyWith<$Res> implements $LoginStateCopyWith<$Res> {
  factory $SuccessLoginCopyWith(SuccessLogin value, $Res Function(SuccessLogin) _then) = _$SuccessLoginCopyWithImpl;
@useResult
$Res call({
 dynamic data
});




}
/// @nodoc
class _$SuccessLoginCopyWithImpl<$Res>
    implements $SuccessLoginCopyWith<$Res> {
  _$SuccessLoginCopyWithImpl(this._self, this._then);

  final SuccessLogin _self;
  final $Res Function(SuccessLogin) _then;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessLogin(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}

/// @nodoc


class ErrorLogin implements LoginState {
  const ErrorLogin({required this.error});
  

 final  ApiErrorModel error;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorLoginCopyWith<ErrorLogin> get copyWith => _$ErrorLoginCopyWithImpl<ErrorLogin>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorLogin&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'LoginState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $ErrorLoginCopyWith<$Res> implements $LoginStateCopyWith<$Res> {
  factory $ErrorLoginCopyWith(ErrorLogin value, $Res Function(ErrorLogin) _then) = _$ErrorLoginCopyWithImpl;
@useResult
$Res call({
 ApiErrorModel error
});




}
/// @nodoc
class _$ErrorLoginCopyWithImpl<$Res>
    implements $ErrorLoginCopyWith<$Res> {
  _$ErrorLoginCopyWithImpl(this._self, this._then);

  final ErrorLogin _self;
  final $Res Function(ErrorLogin) _then;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(ErrorLogin(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ApiErrorModel,
  ));
}


}

/// @nodoc


class TextChangedLogin implements LoginState {
  const TextChangedLogin();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TextChangedLogin);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginState.textChanged()';
}


}




// dart format on
