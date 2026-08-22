// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_info_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppInfoStatus<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppInfoStatus<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppInfoStatus<$T>()';
}


}

/// @nodoc
class $AppInfoStatusCopyWith<T,$Res>  {
$AppInfoStatusCopyWith(AppInfoStatus<T> _, $Res Function(AppInfoStatus<T>) __);
}


/// Adds pattern-matching-related methods to [AppInfoStatus].
extension AppInfoStatusPatterns<T> on AppInfoStatus<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AppInfoInitial<T> value)?  initial,TResult Function( AppInfoLoading<T> value)?  loading,TResult Function( AppInfoError<T> value)?  error,TResult Function( AppInfoSuccess<T> value)?  success,TResult Function( UserBan<T> value)?  userBan,TResult Function( AppStatus<T> value)?  appStatus,TResult Function( AppVersion<T> value)?  appVersion,TResult Function( UserVerified<T> value)?  userVerified,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AppInfoInitial() when initial != null:
return initial(_that);case AppInfoLoading() when loading != null:
return loading(_that);case AppInfoError() when error != null:
return error(_that);case AppInfoSuccess() when success != null:
return success(_that);case UserBan() when userBan != null:
return userBan(_that);case AppStatus() when appStatus != null:
return appStatus(_that);case AppVersion() when appVersion != null:
return appVersion(_that);case UserVerified() when userVerified != null:
return userVerified(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AppInfoInitial<T> value)  initial,required TResult Function( AppInfoLoading<T> value)  loading,required TResult Function( AppInfoError<T> value)  error,required TResult Function( AppInfoSuccess<T> value)  success,required TResult Function( UserBan<T> value)  userBan,required TResult Function( AppStatus<T> value)  appStatus,required TResult Function( AppVersion<T> value)  appVersion,required TResult Function( UserVerified<T> value)  userVerified,}){
final _that = this;
switch (_that) {
case AppInfoInitial():
return initial(_that);case AppInfoLoading():
return loading(_that);case AppInfoError():
return error(_that);case AppInfoSuccess():
return success(_that);case UserBan():
return userBan(_that);case AppStatus():
return appStatus(_that);case AppVersion():
return appVersion(_that);case UserVerified():
return userVerified(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AppInfoInitial<T> value)?  initial,TResult? Function( AppInfoLoading<T> value)?  loading,TResult? Function( AppInfoError<T> value)?  error,TResult? Function( AppInfoSuccess<T> value)?  success,TResult? Function( UserBan<T> value)?  userBan,TResult? Function( AppStatus<T> value)?  appStatus,TResult? Function( AppVersion<T> value)?  appVersion,TResult? Function( UserVerified<T> value)?  userVerified,}){
final _that = this;
switch (_that) {
case AppInfoInitial() when initial != null:
return initial(_that);case AppInfoLoading() when loading != null:
return loading(_that);case AppInfoError() when error != null:
return error(_that);case AppInfoSuccess() when success != null:
return success(_that);case UserBan() when userBan != null:
return userBan(_that);case AppStatus() when appStatus != null:
return appStatus(_that);case AppVersion() when appVersion != null:
return appVersion(_that);case UserVerified() when userVerified != null:
return userVerified(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( String message)?  error,TResult Function( T data)?  success,TResult Function()?  userBan,TResult Function()?  appStatus,TResult Function( T data)?  appVersion,TResult Function( bool state)?  userVerified,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AppInfoInitial() when initial != null:
return initial();case AppInfoLoading() when loading != null:
return loading();case AppInfoError() when error != null:
return error(_that.message);case AppInfoSuccess() when success != null:
return success(_that.data);case UserBan() when userBan != null:
return userBan();case AppStatus() when appStatus != null:
return appStatus();case AppVersion() when appVersion != null:
return appVersion(_that.data);case UserVerified() when userVerified != null:
return userVerified(_that.state);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( String message)  error,required TResult Function( T data)  success,required TResult Function()  userBan,required TResult Function()  appStatus,required TResult Function( T data)  appVersion,required TResult Function( bool state)  userVerified,}) {final _that = this;
switch (_that) {
case AppInfoInitial():
return initial();case AppInfoLoading():
return loading();case AppInfoError():
return error(_that.message);case AppInfoSuccess():
return success(_that.data);case UserBan():
return userBan();case AppStatus():
return appStatus();case AppVersion():
return appVersion(_that.data);case UserVerified():
return userVerified(_that.state);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( String message)?  error,TResult? Function( T data)?  success,TResult? Function()?  userBan,TResult? Function()?  appStatus,TResult? Function( T data)?  appVersion,TResult? Function( bool state)?  userVerified,}) {final _that = this;
switch (_that) {
case AppInfoInitial() when initial != null:
return initial();case AppInfoLoading() when loading != null:
return loading();case AppInfoError() when error != null:
return error(_that.message);case AppInfoSuccess() when success != null:
return success(_that.data);case UserBan() when userBan != null:
return userBan();case AppStatus() when appStatus != null:
return appStatus();case AppVersion() when appVersion != null:
return appVersion(_that.data);case UserVerified() when userVerified != null:
return userVerified(_that.state);case _:
  return null;

}
}

}

/// @nodoc


class AppInfoInitial<T> implements AppInfoStatus<T> {
  const AppInfoInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppInfoInitial<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppInfoStatus<$T>.initial()';
}


}




/// @nodoc


class AppInfoLoading<T> implements AppInfoStatus<T> {
  const AppInfoLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppInfoLoading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppInfoStatus<$T>.loading()';
}


}




/// @nodoc


class AppInfoError<T> implements AppInfoStatus<T> {
  const AppInfoError({required this.message});
  

 final  String message;

/// Create a copy of AppInfoStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppInfoErrorCopyWith<T, AppInfoError<T>> get copyWith => _$AppInfoErrorCopyWithImpl<T, AppInfoError<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppInfoError<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AppInfoStatus<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $AppInfoErrorCopyWith<T,$Res> implements $AppInfoStatusCopyWith<T, $Res> {
  factory $AppInfoErrorCopyWith(AppInfoError<T> value, $Res Function(AppInfoError<T>) _then) = _$AppInfoErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$AppInfoErrorCopyWithImpl<T,$Res>
    implements $AppInfoErrorCopyWith<T, $Res> {
  _$AppInfoErrorCopyWithImpl(this._self, this._then);

  final AppInfoError<T> _self;
  final $Res Function(AppInfoError<T>) _then;

/// Create a copy of AppInfoStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(AppInfoError<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AppInfoSuccess<T> implements AppInfoStatus<T> {
  const AppInfoSuccess(this.data);
  

 final  T data;

/// Create a copy of AppInfoStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppInfoSuccessCopyWith<T, AppInfoSuccess<T>> get copyWith => _$AppInfoSuccessCopyWithImpl<T, AppInfoSuccess<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppInfoSuccess<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'AppInfoStatus<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $AppInfoSuccessCopyWith<T,$Res> implements $AppInfoStatusCopyWith<T, $Res> {
  factory $AppInfoSuccessCopyWith(AppInfoSuccess<T> value, $Res Function(AppInfoSuccess<T>) _then) = _$AppInfoSuccessCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$AppInfoSuccessCopyWithImpl<T,$Res>
    implements $AppInfoSuccessCopyWith<T, $Res> {
  _$AppInfoSuccessCopyWithImpl(this._self, this._then);

  final AppInfoSuccess<T> _self;
  final $Res Function(AppInfoSuccess<T>) _then;

/// Create a copy of AppInfoStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(AppInfoSuccess<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class UserBan<T> implements AppInfoStatus<T> {
  const UserBan();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserBan<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppInfoStatus<$T>.userBan()';
}


}




/// @nodoc


class AppStatus<T> implements AppInfoStatus<T> {
  const AppStatus();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppStatus<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppInfoStatus<$T>.appStatus()';
}


}




/// @nodoc


class AppVersion<T> implements AppInfoStatus<T> {
  const AppVersion(this.data);
  

 final  T data;

/// Create a copy of AppInfoStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppVersionCopyWith<T, AppVersion<T>> get copyWith => _$AppVersionCopyWithImpl<T, AppVersion<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppVersion<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'AppInfoStatus<$T>.appVersion(data: $data)';
}


}

/// @nodoc
abstract mixin class $AppVersionCopyWith<T,$Res> implements $AppInfoStatusCopyWith<T, $Res> {
  factory $AppVersionCopyWith(AppVersion<T> value, $Res Function(AppVersion<T>) _then) = _$AppVersionCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$AppVersionCopyWithImpl<T,$Res>
    implements $AppVersionCopyWith<T, $Res> {
  _$AppVersionCopyWithImpl(this._self, this._then);

  final AppVersion<T> _self;
  final $Res Function(AppVersion<T>) _then;

/// Create a copy of AppInfoStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(AppVersion<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class UserVerified<T> implements AppInfoStatus<T> {
  const UserVerified({required this.state});
  

 final  bool state;

/// Create a copy of AppInfoStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserVerifiedCopyWith<T, UserVerified<T>> get copyWith => _$UserVerifiedCopyWithImpl<T, UserVerified<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserVerified<T>&&(identical(other.state, state) || other.state == state));
}


@override
int get hashCode => Object.hash(runtimeType,state);

@override
String toString() {
  return 'AppInfoStatus<$T>.userVerified(state: $state)';
}


}

/// @nodoc
abstract mixin class $UserVerifiedCopyWith<T,$Res> implements $AppInfoStatusCopyWith<T, $Res> {
  factory $UserVerifiedCopyWith(UserVerified<T> value, $Res Function(UserVerified<T>) _then) = _$UserVerifiedCopyWithImpl;
@useResult
$Res call({
 bool state
});




}
/// @nodoc
class _$UserVerifiedCopyWithImpl<T,$Res>
    implements $UserVerifiedCopyWith<T, $Res> {
  _$UserVerifiedCopyWithImpl(this._self, this._then);

  final UserVerified<T> _self;
  final $Res Function(UserVerified<T>) _then;

/// Create a copy of AppInfoStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? state = null,}) {
  return _then(UserVerified<T>(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
