// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChannelStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChannelStates<$T>()';
}


}

/// @nodoc
class $ChannelStatesCopyWith<T,$Res>  {
$ChannelStatesCopyWith(ChannelStates<T> _, $Res Function(ChannelStates<T>) __);
}


/// Adds pattern-matching-related methods to [ChannelStates].
extension ChannelStatesPatterns<T> on ChannelStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InitialChannel<T> value)?  initial,TResult Function( LoadingChannel<T> value)?  loading,TResult Function( LoadingSendingMessage<T> value)?  loadingSendingMessage,TResult Function( LoadedChannel<T> value)?  loaded,TResult Function( SuccessChannel<T> value)?  success,TResult Function( ErrorChannel<T> value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InitialChannel() when initial != null:
return initial(_that);case LoadingChannel() when loading != null:
return loading(_that);case LoadingSendingMessage() when loadingSendingMessage != null:
return loadingSendingMessage(_that);case LoadedChannel() when loaded != null:
return loaded(_that);case SuccessChannel() when success != null:
return success(_that);case ErrorChannel() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InitialChannel<T> value)  initial,required TResult Function( LoadingChannel<T> value)  loading,required TResult Function( LoadingSendingMessage<T> value)  loadingSendingMessage,required TResult Function( LoadedChannel<T> value)  loaded,required TResult Function( SuccessChannel<T> value)  success,required TResult Function( ErrorChannel<T> value)  error,}){
final _that = this;
switch (_that) {
case InitialChannel():
return initial(_that);case LoadingChannel():
return loading(_that);case LoadingSendingMessage():
return loadingSendingMessage(_that);case LoadedChannel():
return loaded(_that);case SuccessChannel():
return success(_that);case ErrorChannel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InitialChannel<T> value)?  initial,TResult? Function( LoadingChannel<T> value)?  loading,TResult? Function( LoadingSendingMessage<T> value)?  loadingSendingMessage,TResult? Function( LoadedChannel<T> value)?  loaded,TResult? Function( SuccessChannel<T> value)?  success,TResult? Function( ErrorChannel<T> value)?  error,}){
final _that = this;
switch (_that) {
case InitialChannel() when initial != null:
return initial(_that);case LoadingChannel() when loading != null:
return loading(_that);case LoadingSendingMessage() when loadingSendingMessage != null:
return loadingSendingMessage(_that);case LoadedChannel() when loaded != null:
return loaded(_that);case SuccessChannel() when success != null:
return success(_that);case ErrorChannel() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  loadingSendingMessage,TResult Function()?  loaded,TResult Function( T data)?  success,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InitialChannel() when initial != null:
return initial();case LoadingChannel() when loading != null:
return loading();case LoadingSendingMessage() when loadingSendingMessage != null:
return loadingSendingMessage();case LoadedChannel() when loaded != null:
return loaded();case SuccessChannel() when success != null:
return success(_that.data);case ErrorChannel() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  loadingSendingMessage,required TResult Function()  loaded,required TResult Function( T data)  success,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case InitialChannel():
return initial();case LoadingChannel():
return loading();case LoadingSendingMessage():
return loadingSendingMessage();case LoadedChannel():
return loaded();case SuccessChannel():
return success(_that.data);case ErrorChannel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  loadingSendingMessage,TResult? Function()?  loaded,TResult? Function( T data)?  success,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case InitialChannel() when initial != null:
return initial();case LoadingChannel() when loading != null:
return loading();case LoadingSendingMessage() when loadingSendingMessage != null:
return loadingSendingMessage();case LoadedChannel() when loaded != null:
return loaded();case SuccessChannel() when success != null:
return success(_that.data);case ErrorChannel() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class InitialChannel<T> implements ChannelStates<T> {
  const InitialChannel();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InitialChannel<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChannelStates<$T>.initial()';
}


}




/// @nodoc


class LoadingChannel<T> implements ChannelStates<T> {
  const LoadingChannel();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingChannel<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChannelStates<$T>.loading()';
}


}




/// @nodoc


class LoadingSendingMessage<T> implements ChannelStates<T> {
  const LoadingSendingMessage();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingSendingMessage<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChannelStates<$T>.loadingSendingMessage()';
}


}




/// @nodoc


class LoadedChannel<T> implements ChannelStates<T> {
  const LoadedChannel();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadedChannel<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChannelStates<$T>.loaded()';
}


}




/// @nodoc


class SuccessChannel<T> implements ChannelStates<T> {
  const SuccessChannel(this.data);
  

 final  T data;

/// Create a copy of ChannelStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessChannelCopyWith<T, SuccessChannel<T>> get copyWith => _$SuccessChannelCopyWithImpl<T, SuccessChannel<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessChannel<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'ChannelStates<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessChannelCopyWith<T,$Res> implements $ChannelStatesCopyWith<T, $Res> {
  factory $SuccessChannelCopyWith(SuccessChannel<T> value, $Res Function(SuccessChannel<T>) _then) = _$SuccessChannelCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessChannelCopyWithImpl<T,$Res>
    implements $SuccessChannelCopyWith<T, $Res> {
  _$SuccessChannelCopyWithImpl(this._self, this._then);

  final SuccessChannel<T> _self;
  final $Res Function(SuccessChannel<T>) _then;

/// Create a copy of ChannelStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessChannel<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class ErrorChannel<T> implements ChannelStates<T> {
  const ErrorChannel({required this.message});
  

 final  String message;

/// Create a copy of ChannelStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorChannelCopyWith<T, ErrorChannel<T>> get copyWith => _$ErrorChannelCopyWithImpl<T, ErrorChannel<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorChannel<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ChannelStates<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorChannelCopyWith<T,$Res> implements $ChannelStatesCopyWith<T, $Res> {
  factory $ErrorChannelCopyWith(ErrorChannel<T> value, $Res Function(ErrorChannel<T>) _then) = _$ErrorChannelCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorChannelCopyWithImpl<T,$Res>
    implements $ErrorChannelCopyWith<T, $Res> {
  _$ErrorChannelCopyWithImpl(this._self, this._then);

  final ErrorChannel<T> _self;
  final $Res Function(ErrorChannel<T>) _then;

/// Create a copy of ChannelStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorChannel<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
