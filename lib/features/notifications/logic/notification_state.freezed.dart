// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationState()';
}


}

/// @nodoc
class $NotificationStateCopyWith<$Res>  {
$NotificationStateCopyWith(NotificationState _, $Res Function(NotificationState) __);
}


/// Adds pattern-matching-related methods to [NotificationState].
extension NotificationStatePatterns on NotificationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial value)?  initial,TResult Function( LoadingNotificationState value)?  loading,TResult Function( NotificationsSuccess value)?  notificationsSuccess,TResult Function( CountSuccess value)?  countSuccess,TResult Function( ErrorNotificationState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case LoadingNotificationState() when loading != null:
return loading(_that);case NotificationsSuccess() when notificationsSuccess != null:
return notificationsSuccess(_that);case CountSuccess() when countSuccess != null:
return countSuccess(_that);case ErrorNotificationState() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial value)  initial,required TResult Function( LoadingNotificationState value)  loading,required TResult Function( NotificationsSuccess value)  notificationsSuccess,required TResult Function( CountSuccess value)  countSuccess,required TResult Function( ErrorNotificationState value)  error,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case LoadingNotificationState():
return loading(_that);case NotificationsSuccess():
return notificationsSuccess(_that);case CountSuccess():
return countSuccess(_that);case ErrorNotificationState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial value)?  initial,TResult? Function( LoadingNotificationState value)?  loading,TResult? Function( NotificationsSuccess value)?  notificationsSuccess,TResult? Function( CountSuccess value)?  countSuccess,TResult? Function( ErrorNotificationState value)?  error,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case LoadingNotificationState() when loading != null:
return loading(_that);case NotificationsSuccess() when notificationsSuccess != null:
return notificationsSuccess(_that);case CountSuccess() when countSuccess != null:
return countSuccess(_that);case ErrorNotificationState() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<NotificationModel> notifications)?  notificationsSuccess,TResult Function( int count)?  countSuccess,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case LoadingNotificationState() when loading != null:
return loading();case NotificationsSuccess() when notificationsSuccess != null:
return notificationsSuccess(_that.notifications);case CountSuccess() when countSuccess != null:
return countSuccess(_that.count);case ErrorNotificationState() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<NotificationModel> notifications)  notificationsSuccess,required TResult Function( int count)  countSuccess,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case Initial():
return initial();case LoadingNotificationState():
return loading();case NotificationsSuccess():
return notificationsSuccess(_that.notifications);case CountSuccess():
return countSuccess(_that.count);case ErrorNotificationState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<NotificationModel> notifications)?  notificationsSuccess,TResult? Function( int count)?  countSuccess,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case LoadingNotificationState() when loading != null:
return loading();case NotificationsSuccess() when notificationsSuccess != null:
return notificationsSuccess(_that.notifications);case CountSuccess() when countSuccess != null:
return countSuccess(_that.count);case ErrorNotificationState() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class Initial implements NotificationState {
  const Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationState.initial()';
}


}




/// @nodoc


class LoadingNotificationState implements NotificationState {
  const LoadingNotificationState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingNotificationState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationState.loading()';
}


}




/// @nodoc


class NotificationsSuccess implements NotificationState {
  const NotificationsSuccess(final  List<NotificationModel> notifications): _notifications = notifications;
  

 final  List<NotificationModel> _notifications;
 List<NotificationModel> get notifications {
  if (_notifications is EqualUnmodifiableListView) return _notifications;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notifications);
}


/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationsSuccessCopyWith<NotificationsSuccess> get copyWith => _$NotificationsSuccessCopyWithImpl<NotificationsSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsSuccess&&const DeepCollectionEquality().equals(other._notifications, _notifications));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_notifications));

@override
String toString() {
  return 'NotificationState.notificationsSuccess(notifications: $notifications)';
}


}

/// @nodoc
abstract mixin class $NotificationsSuccessCopyWith<$Res> implements $NotificationStateCopyWith<$Res> {
  factory $NotificationsSuccessCopyWith(NotificationsSuccess value, $Res Function(NotificationsSuccess) _then) = _$NotificationsSuccessCopyWithImpl;
@useResult
$Res call({
 List<NotificationModel> notifications
});




}
/// @nodoc
class _$NotificationsSuccessCopyWithImpl<$Res>
    implements $NotificationsSuccessCopyWith<$Res> {
  _$NotificationsSuccessCopyWithImpl(this._self, this._then);

  final NotificationsSuccess _self;
  final $Res Function(NotificationsSuccess) _then;

/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? notifications = null,}) {
  return _then(NotificationsSuccess(
null == notifications ? _self._notifications : notifications // ignore: cast_nullable_to_non_nullable
as List<NotificationModel>,
  ));
}


}

/// @nodoc


class CountSuccess implements NotificationState {
  const CountSuccess(this.count);
  

 final  int count;

/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CountSuccessCopyWith<CountSuccess> get copyWith => _$CountSuccessCopyWithImpl<CountSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CountSuccess&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode => Object.hash(runtimeType,count);

@override
String toString() {
  return 'NotificationState.countSuccess(count: $count)';
}


}

/// @nodoc
abstract mixin class $CountSuccessCopyWith<$Res> implements $NotificationStateCopyWith<$Res> {
  factory $CountSuccessCopyWith(CountSuccess value, $Res Function(CountSuccess) _then) = _$CountSuccessCopyWithImpl;
@useResult
$Res call({
 int count
});




}
/// @nodoc
class _$CountSuccessCopyWithImpl<$Res>
    implements $CountSuccessCopyWith<$Res> {
  _$CountSuccessCopyWithImpl(this._self, this._then);

  final CountSuccess _self;
  final $Res Function(CountSuccess) _then;

/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? count = null,}) {
  return _then(CountSuccess(
null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ErrorNotificationState implements NotificationState {
  const ErrorNotificationState({required this.message});
  

 final  String message;

/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorNotificationStateCopyWith<ErrorNotificationState> get copyWith => _$ErrorNotificationStateCopyWithImpl<ErrorNotificationState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorNotificationState&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'NotificationState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorNotificationStateCopyWith<$Res> implements $NotificationStateCopyWith<$Res> {
  factory $ErrorNotificationStateCopyWith(ErrorNotificationState value, $Res Function(ErrorNotificationState) _then) = _$ErrorNotificationStateCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorNotificationStateCopyWithImpl<$Res>
    implements $ErrorNotificationStateCopyWith<$Res> {
  _$ErrorNotificationStateCopyWithImpl(this._self, this._then);

  final ErrorNotificationState _self;
  final $Res Function(ErrorNotificationState) _then;

/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorNotificationState(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
