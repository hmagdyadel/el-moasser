// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState()';
}


}

/// @nodoc
class $ProfileStateCopyWith<$Res>  {
$ProfileStateCopyWith(ProfileState _, $Res Function(ProfileState) __);
}


/// Adds pattern-matching-related methods to [ProfileState].
extension ProfileStatePatterns on ProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( LoadingProfile value)?  loading,TResult Function( IdleProfile value)?  idle,TResult Function( ErrorProfile value)?  error,TResult Function( ApplyReferralCodeSuccess value)?  applyReferralCodeSuccess,TResult Function( ApplyReferralCodeError value)?  applyReferralCodeError,TResult Function( ApplyReferralCodeLoading value)?  applyReferralCodeLoading,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case LoadingProfile() when loading != null:
return loading(_that);case IdleProfile() when idle != null:
return idle(_that);case ErrorProfile() when error != null:
return error(_that);case ApplyReferralCodeSuccess() when applyReferralCodeSuccess != null:
return applyReferralCodeSuccess(_that);case ApplyReferralCodeError() when applyReferralCodeError != null:
return applyReferralCodeError(_that);case ApplyReferralCodeLoading() when applyReferralCodeLoading != null:
return applyReferralCodeLoading(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( LoadingProfile value)  loading,required TResult Function( IdleProfile value)  idle,required TResult Function( ErrorProfile value)  error,required TResult Function( ApplyReferralCodeSuccess value)  applyReferralCodeSuccess,required TResult Function( ApplyReferralCodeError value)  applyReferralCodeError,required TResult Function( ApplyReferralCodeLoading value)  applyReferralCodeLoading,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case LoadingProfile():
return loading(_that);case IdleProfile():
return idle(_that);case ErrorProfile():
return error(_that);case ApplyReferralCodeSuccess():
return applyReferralCodeSuccess(_that);case ApplyReferralCodeError():
return applyReferralCodeError(_that);case ApplyReferralCodeLoading():
return applyReferralCodeLoading(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( LoadingProfile value)?  loading,TResult? Function( IdleProfile value)?  idle,TResult? Function( ErrorProfile value)?  error,TResult? Function( ApplyReferralCodeSuccess value)?  applyReferralCodeSuccess,TResult? Function( ApplyReferralCodeError value)?  applyReferralCodeError,TResult? Function( ApplyReferralCodeLoading value)?  applyReferralCodeLoading,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case LoadingProfile() when loading != null:
return loading(_that);case IdleProfile() when idle != null:
return idle(_that);case ErrorProfile() when error != null:
return error(_that);case ApplyReferralCodeSuccess() when applyReferralCodeSuccess != null:
return applyReferralCodeSuccess(_that);case ApplyReferralCodeError() when applyReferralCodeError != null:
return applyReferralCodeError(_that);case ApplyReferralCodeLoading() when applyReferralCodeLoading != null:
return applyReferralCodeLoading(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( UserDataModel? userData,  GamificationModel? gamification)?  idle,TResult Function( String message,  int? errorCode)?  error,TResult Function()?  applyReferralCodeSuccess,TResult Function( String message)?  applyReferralCodeError,TResult Function()?  applyReferralCodeLoading,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case LoadingProfile() when loading != null:
return loading();case IdleProfile() when idle != null:
return idle(_that.userData,_that.gamification);case ErrorProfile() when error != null:
return error(_that.message,_that.errorCode);case ApplyReferralCodeSuccess() when applyReferralCodeSuccess != null:
return applyReferralCodeSuccess();case ApplyReferralCodeError() when applyReferralCodeError != null:
return applyReferralCodeError(_that.message);case ApplyReferralCodeLoading() when applyReferralCodeLoading != null:
return applyReferralCodeLoading();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( UserDataModel? userData,  GamificationModel? gamification)  idle,required TResult Function( String message,  int? errorCode)  error,required TResult Function()  applyReferralCodeSuccess,required TResult Function( String message)  applyReferralCodeError,required TResult Function()  applyReferralCodeLoading,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case LoadingProfile():
return loading();case IdleProfile():
return idle(_that.userData,_that.gamification);case ErrorProfile():
return error(_that.message,_that.errorCode);case ApplyReferralCodeSuccess():
return applyReferralCodeSuccess();case ApplyReferralCodeError():
return applyReferralCodeError(_that.message);case ApplyReferralCodeLoading():
return applyReferralCodeLoading();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( UserDataModel? userData,  GamificationModel? gamification)?  idle,TResult? Function( String message,  int? errorCode)?  error,TResult? Function()?  applyReferralCodeSuccess,TResult? Function( String message)?  applyReferralCodeError,TResult? Function()?  applyReferralCodeLoading,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case LoadingProfile() when loading != null:
return loading();case IdleProfile() when idle != null:
return idle(_that.userData,_that.gamification);case ErrorProfile() when error != null:
return error(_that.message,_that.errorCode);case ApplyReferralCodeSuccess() when applyReferralCodeSuccess != null:
return applyReferralCodeSuccess();case ApplyReferralCodeError() when applyReferralCodeError != null:
return applyReferralCodeError(_that.message);case ApplyReferralCodeLoading() when applyReferralCodeLoading != null:
return applyReferralCodeLoading();case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ProfileState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState.initial()';
}


}




/// @nodoc


class LoadingProfile implements ProfileState {
  const LoadingProfile();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingProfile);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState.loading()';
}


}




/// @nodoc


class IdleProfile implements ProfileState {
  const IdleProfile({required this.userData, required this.gamification});
  

 final  UserDataModel? userData;
 final  GamificationModel? gamification;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IdleProfileCopyWith<IdleProfile> get copyWith => _$IdleProfileCopyWithImpl<IdleProfile>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IdleProfile&&(identical(other.userData, userData) || other.userData == userData)&&(identical(other.gamification, gamification) || other.gamification == gamification));
}


@override
int get hashCode => Object.hash(runtimeType,userData,gamification);

@override
String toString() {
  return 'ProfileState.idle(userData: $userData, gamification: $gamification)';
}


}

/// @nodoc
abstract mixin class $IdleProfileCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory $IdleProfileCopyWith(IdleProfile value, $Res Function(IdleProfile) _then) = _$IdleProfileCopyWithImpl;
@useResult
$Res call({
 UserDataModel? userData, GamificationModel? gamification
});




}
/// @nodoc
class _$IdleProfileCopyWithImpl<$Res>
    implements $IdleProfileCopyWith<$Res> {
  _$IdleProfileCopyWithImpl(this._self, this._then);

  final IdleProfile _self;
  final $Res Function(IdleProfile) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userData = freezed,Object? gamification = freezed,}) {
  return _then(IdleProfile(
userData: freezed == userData ? _self.userData : userData // ignore: cast_nullable_to_non_nullable
as UserDataModel?,gamification: freezed == gamification ? _self.gamification : gamification // ignore: cast_nullable_to_non_nullable
as GamificationModel?,
  ));
}


}

/// @nodoc


class ErrorProfile implements ProfileState {
  const ErrorProfile({required this.message, this.errorCode});
  

 final  String message;
 final  int? errorCode;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorProfileCopyWith<ErrorProfile> get copyWith => _$ErrorProfileCopyWithImpl<ErrorProfile>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorProfile&&(identical(other.message, message) || other.message == message)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}


@override
int get hashCode => Object.hash(runtimeType,message,errorCode);

@override
String toString() {
  return 'ProfileState.error(message: $message, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class $ErrorProfileCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory $ErrorProfileCopyWith(ErrorProfile value, $Res Function(ErrorProfile) _then) = _$ErrorProfileCopyWithImpl;
@useResult
$Res call({
 String message, int? errorCode
});




}
/// @nodoc
class _$ErrorProfileCopyWithImpl<$Res>
    implements $ErrorProfileCopyWith<$Res> {
  _$ErrorProfileCopyWithImpl(this._self, this._then);

  final ErrorProfile _self;
  final $Res Function(ErrorProfile) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,Object? errorCode = freezed,}) {
  return _then(ErrorProfile(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class ApplyReferralCodeSuccess implements ProfileState {
  const ApplyReferralCodeSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplyReferralCodeSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState.applyReferralCodeSuccess()';
}


}




/// @nodoc


class ApplyReferralCodeError implements ProfileState {
  const ApplyReferralCodeError({required this.message});
  

 final  String message;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApplyReferralCodeErrorCopyWith<ApplyReferralCodeError> get copyWith => _$ApplyReferralCodeErrorCopyWithImpl<ApplyReferralCodeError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplyReferralCodeError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ProfileState.applyReferralCodeError(message: $message)';
}


}

/// @nodoc
abstract mixin class $ApplyReferralCodeErrorCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory $ApplyReferralCodeErrorCopyWith(ApplyReferralCodeError value, $Res Function(ApplyReferralCodeError) _then) = _$ApplyReferralCodeErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ApplyReferralCodeErrorCopyWithImpl<$Res>
    implements $ApplyReferralCodeErrorCopyWith<$Res> {
  _$ApplyReferralCodeErrorCopyWithImpl(this._self, this._then);

  final ApplyReferralCodeError _self;
  final $Res Function(ApplyReferralCodeError) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ApplyReferralCodeError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ApplyReferralCodeLoading implements ProfileState {
  const ApplyReferralCodeLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplyReferralCodeLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileState.applyReferralCodeLoading()';
}


}




// dart format on
