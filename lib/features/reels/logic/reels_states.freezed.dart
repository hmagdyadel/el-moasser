// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reels_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReelsStatus<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReelsStatus<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReelsStatus<$T>()';
}


}

/// @nodoc
class $ReelsStatusCopyWith<T,$Res>  {
$ReelsStatusCopyWith(ReelsStatus<T> _, $Res Function(ReelsStatus<T>) __);
}


/// Adds pattern-matching-related methods to [ReelsStatus].
extension ReelsStatusPatterns<T> on ReelsStatus<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ReelsInitial<T> value)?  initial,TResult Function( ReelsLoading<T> value)?  loading,TResult Function( ReelsEmpty<T> value)?  empty,TResult Function( ReelsLoadingMore<T> value)?  loadingMore,TResult Function( ReelsError<T> value)?  error,TResult Function( ReelsSuccess<T> value)?  success,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ReelsInitial() when initial != null:
return initial(_that);case ReelsLoading() when loading != null:
return loading(_that);case ReelsEmpty() when empty != null:
return empty(_that);case ReelsLoadingMore() when loadingMore != null:
return loadingMore(_that);case ReelsError() when error != null:
return error(_that);case ReelsSuccess() when success != null:
return success(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ReelsInitial<T> value)  initial,required TResult Function( ReelsLoading<T> value)  loading,required TResult Function( ReelsEmpty<T> value)  empty,required TResult Function( ReelsLoadingMore<T> value)  loadingMore,required TResult Function( ReelsError<T> value)  error,required TResult Function( ReelsSuccess<T> value)  success,}){
final _that = this;
switch (_that) {
case ReelsInitial():
return initial(_that);case ReelsLoading():
return loading(_that);case ReelsEmpty():
return empty(_that);case ReelsLoadingMore():
return loadingMore(_that);case ReelsError():
return error(_that);case ReelsSuccess():
return success(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ReelsInitial<T> value)?  initial,TResult? Function( ReelsLoading<T> value)?  loading,TResult? Function( ReelsEmpty<T> value)?  empty,TResult? Function( ReelsLoadingMore<T> value)?  loadingMore,TResult? Function( ReelsError<T> value)?  error,TResult? Function( ReelsSuccess<T> value)?  success,}){
final _that = this;
switch (_that) {
case ReelsInitial() when initial != null:
return initial(_that);case ReelsLoading() when loading != null:
return loading(_that);case ReelsEmpty() when empty != null:
return empty(_that);case ReelsLoadingMore() when loadingMore != null:
return loadingMore(_that);case ReelsError() when error != null:
return error(_that);case ReelsSuccess() when success != null:
return success(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  empty,TResult Function()?  loadingMore,TResult Function( ApiErrorModel error)?  error,TResult Function( T data)?  success,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ReelsInitial() when initial != null:
return initial();case ReelsLoading() when loading != null:
return loading();case ReelsEmpty() when empty != null:
return empty();case ReelsLoadingMore() when loadingMore != null:
return loadingMore();case ReelsError() when error != null:
return error(_that.error);case ReelsSuccess() when success != null:
return success(_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  empty,required TResult Function()  loadingMore,required TResult Function( ApiErrorModel error)  error,required TResult Function( T data)  success,}) {final _that = this;
switch (_that) {
case ReelsInitial():
return initial();case ReelsLoading():
return loading();case ReelsEmpty():
return empty();case ReelsLoadingMore():
return loadingMore();case ReelsError():
return error(_that.error);case ReelsSuccess():
return success(_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  empty,TResult? Function()?  loadingMore,TResult? Function( ApiErrorModel error)?  error,TResult? Function( T data)?  success,}) {final _that = this;
switch (_that) {
case ReelsInitial() when initial != null:
return initial();case ReelsLoading() when loading != null:
return loading();case ReelsEmpty() when empty != null:
return empty();case ReelsLoadingMore() when loadingMore != null:
return loadingMore();case ReelsError() when error != null:
return error(_that.error);case ReelsSuccess() when success != null:
return success(_that.data);case _:
  return null;

}
}

}

/// @nodoc


class ReelsInitial<T> implements ReelsStatus<T> {
  const ReelsInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReelsInitial<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReelsStatus<$T>.initial()';
}


}




/// @nodoc


class ReelsLoading<T> implements ReelsStatus<T> {
  const ReelsLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReelsLoading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReelsStatus<$T>.loading()';
}


}




/// @nodoc


class ReelsEmpty<T> implements ReelsStatus<T> {
  const ReelsEmpty();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReelsEmpty<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReelsStatus<$T>.empty()';
}


}




/// @nodoc


class ReelsLoadingMore<T> implements ReelsStatus<T> {
  const ReelsLoadingMore();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReelsLoadingMore<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReelsStatus<$T>.loadingMore()';
}


}




/// @nodoc


class ReelsError<T> implements ReelsStatus<T> {
  const ReelsError({required this.error});
  

 final  ApiErrorModel error;

/// Create a copy of ReelsStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReelsErrorCopyWith<T, ReelsError<T>> get copyWith => _$ReelsErrorCopyWithImpl<T, ReelsError<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReelsError<T>&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'ReelsStatus<$T>.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $ReelsErrorCopyWith<T,$Res> implements $ReelsStatusCopyWith<T, $Res> {
  factory $ReelsErrorCopyWith(ReelsError<T> value, $Res Function(ReelsError<T>) _then) = _$ReelsErrorCopyWithImpl;
@useResult
$Res call({
 ApiErrorModel error
});




}
/// @nodoc
class _$ReelsErrorCopyWithImpl<T,$Res>
    implements $ReelsErrorCopyWith<T, $Res> {
  _$ReelsErrorCopyWithImpl(this._self, this._then);

  final ReelsError<T> _self;
  final $Res Function(ReelsError<T>) _then;

/// Create a copy of ReelsStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(ReelsError<T>(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ApiErrorModel,
  ));
}


}

/// @nodoc


class ReelsSuccess<T> implements ReelsStatus<T> {
  const ReelsSuccess(this.data);
  

 final  T data;

/// Create a copy of ReelsStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReelsSuccessCopyWith<T, ReelsSuccess<T>> get copyWith => _$ReelsSuccessCopyWithImpl<T, ReelsSuccess<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReelsSuccess<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'ReelsStatus<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $ReelsSuccessCopyWith<T,$Res> implements $ReelsStatusCopyWith<T, $Res> {
  factory $ReelsSuccessCopyWith(ReelsSuccess<T> value, $Res Function(ReelsSuccess<T>) _then) = _$ReelsSuccessCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$ReelsSuccessCopyWithImpl<T,$Res>
    implements $ReelsSuccessCopyWith<T, $Res> {
  _$ReelsSuccessCopyWithImpl(this._self, this._then);

  final ReelsSuccess<T> _self;
  final $Res Function(ReelsSuccess<T>) _then;

/// Create a copy of ReelsStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(ReelsSuccess<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

// dart format on
