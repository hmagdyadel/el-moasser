// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_player_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VideoPlayerState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoPlayerState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VideoPlayerState()';
}


}

/// @nodoc
class $VideoPlayerStateCopyWith<$Res>  {
$VideoPlayerStateCopyWith(VideoPlayerState _, $Res Function(VideoPlayerState) __);
}


/// Adds pattern-matching-related methods to [VideoPlayerState].
extension VideoPlayerStatePatterns on VideoPlayerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( VideoPlayerInitial value)?  initial,TResult Function( VideoPlayerLoading value)?  loading,TResult Function( VideoPlayerReady value)?  ready,TResult Function( VideoPlayerError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case VideoPlayerInitial() when initial != null:
return initial(_that);case VideoPlayerLoading() when loading != null:
return loading(_that);case VideoPlayerReady() when ready != null:
return ready(_that);case VideoPlayerError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( VideoPlayerInitial value)  initial,required TResult Function( VideoPlayerLoading value)  loading,required TResult Function( VideoPlayerReady value)  ready,required TResult Function( VideoPlayerError value)  error,}){
final _that = this;
switch (_that) {
case VideoPlayerInitial():
return initial(_that);case VideoPlayerLoading():
return loading(_that);case VideoPlayerReady():
return ready(_that);case VideoPlayerError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( VideoPlayerInitial value)?  initial,TResult? Function( VideoPlayerLoading value)?  loading,TResult? Function( VideoPlayerReady value)?  ready,TResult? Function( VideoPlayerError value)?  error,}){
final _that = this;
switch (_that) {
case VideoPlayerInitial() when initial != null:
return initial(_that);case VideoPlayerLoading() when loading != null:
return loading(_that);case VideoPlayerReady() when ready != null:
return ready(_that);case VideoPlayerError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( BetterPlayerController controller,  ChangeArguments changes)?  ready,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case VideoPlayerInitial() when initial != null:
return initial();case VideoPlayerLoading() when loading != null:
return loading();case VideoPlayerReady() when ready != null:
return ready(_that.controller,_that.changes);case VideoPlayerError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( BetterPlayerController controller,  ChangeArguments changes)  ready,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case VideoPlayerInitial():
return initial();case VideoPlayerLoading():
return loading();case VideoPlayerReady():
return ready(_that.controller,_that.changes);case VideoPlayerError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( BetterPlayerController controller,  ChangeArguments changes)?  ready,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case VideoPlayerInitial() when initial != null:
return initial();case VideoPlayerLoading() when loading != null:
return loading();case VideoPlayerReady() when ready != null:
return ready(_that.controller,_that.changes);case VideoPlayerError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class VideoPlayerInitial implements VideoPlayerState {
  const VideoPlayerInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoPlayerInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VideoPlayerState.initial()';
}


}




/// @nodoc


class VideoPlayerLoading implements VideoPlayerState {
  const VideoPlayerLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoPlayerLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VideoPlayerState.loading()';
}


}




/// @nodoc


class VideoPlayerReady implements VideoPlayerState {
  const VideoPlayerReady({required this.controller, required this.changes});
  

 final  BetterPlayerController controller;
 final  ChangeArguments changes;

/// Create a copy of VideoPlayerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoPlayerReadyCopyWith<VideoPlayerReady> get copyWith => _$VideoPlayerReadyCopyWithImpl<VideoPlayerReady>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoPlayerReady&&(identical(other.controller, controller) || other.controller == controller)&&(identical(other.changes, changes) || other.changes == changes));
}


@override
int get hashCode => Object.hash(runtimeType,controller,changes);

@override
String toString() {
  return 'VideoPlayerState.ready(controller: $controller, changes: $changes)';
}


}

/// @nodoc
abstract mixin class $VideoPlayerReadyCopyWith<$Res> implements $VideoPlayerStateCopyWith<$Res> {
  factory $VideoPlayerReadyCopyWith(VideoPlayerReady value, $Res Function(VideoPlayerReady) _then) = _$VideoPlayerReadyCopyWithImpl;
@useResult
$Res call({
 BetterPlayerController controller, ChangeArguments changes
});




}
/// @nodoc
class _$VideoPlayerReadyCopyWithImpl<$Res>
    implements $VideoPlayerReadyCopyWith<$Res> {
  _$VideoPlayerReadyCopyWithImpl(this._self, this._then);

  final VideoPlayerReady _self;
  final $Res Function(VideoPlayerReady) _then;

/// Create a copy of VideoPlayerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? controller = null,Object? changes = null,}) {
  return _then(VideoPlayerReady(
controller: null == controller ? _self.controller : controller // ignore: cast_nullable_to_non_nullable
as BetterPlayerController,changes: null == changes ? _self.changes : changes // ignore: cast_nullable_to_non_nullable
as ChangeArguments,
  ));
}


}

/// @nodoc


class VideoPlayerError implements VideoPlayerState {
  const VideoPlayerError({required this.message});
  

 final  String message;

/// Create a copy of VideoPlayerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoPlayerErrorCopyWith<VideoPlayerError> get copyWith => _$VideoPlayerErrorCopyWithImpl<VideoPlayerError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoPlayerError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'VideoPlayerState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $VideoPlayerErrorCopyWith<$Res> implements $VideoPlayerStateCopyWith<$Res> {
  factory $VideoPlayerErrorCopyWith(VideoPlayerError value, $Res Function(VideoPlayerError) _then) = _$VideoPlayerErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$VideoPlayerErrorCopyWithImpl<$Res>
    implements $VideoPlayerErrorCopyWith<$Res> {
  _$VideoPlayerErrorCopyWithImpl(this._self, this._then);

  final VideoPlayerError _self;
  final $Res Function(VideoPlayerError) _then;

/// Create a copy of VideoPlayerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(VideoPlayerError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
