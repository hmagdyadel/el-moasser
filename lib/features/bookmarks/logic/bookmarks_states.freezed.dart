// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bookmarks_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookmarksStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookmarksStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BookmarksStates<$T>()';
}


}

/// @nodoc
class $BookmarksStatesCopyWith<T,$Res>  {
$BookmarksStatesCopyWith(BookmarksStates<T> _, $Res Function(BookmarksStates<T>) __);
}


/// Adds pattern-matching-related methods to [BookmarksStates].
extension BookmarksStatesPatterns<T> on BookmarksStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial<T> value)?  initial,TResult Function( Loading<T> value)?  loading,TResult Function( Loaded<T> value)?  loaded,TResult Function( EmptyInput<T> value)?  emptyInput,TResult Function( Success<T> value)?  success,TResult Function( Error<T> value)?  error,TResult Function( BookmarkUpdated<T> value)?  bookmarkUpdated,TResult Function( LoLoading<T> value)?  loLoading,TResult Function( LoError<T> value)?  loError,TResult Function( EmptySearch<T> value)?  emptySearch,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case EmptyInput() when emptyInput != null:
return emptyInput(_that);case Success() when success != null:
return success(_that);case Error() when error != null:
return error(_that);case BookmarkUpdated() when bookmarkUpdated != null:
return bookmarkUpdated(_that);case LoLoading() when loLoading != null:
return loLoading(_that);case LoError() when loError != null:
return loError(_that);case EmptySearch() when emptySearch != null:
return emptySearch(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial<T> value)  initial,required TResult Function( Loading<T> value)  loading,required TResult Function( Loaded<T> value)  loaded,required TResult Function( EmptyInput<T> value)  emptyInput,required TResult Function( Success<T> value)  success,required TResult Function( Error<T> value)  error,required TResult Function( BookmarkUpdated<T> value)  bookmarkUpdated,required TResult Function( LoLoading<T> value)  loLoading,required TResult Function( LoError<T> value)  loError,required TResult Function( EmptySearch<T> value)  emptySearch,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case Loading():
return loading(_that);case Loaded():
return loaded(_that);case EmptyInput():
return emptyInput(_that);case Success():
return success(_that);case Error():
return error(_that);case BookmarkUpdated():
return bookmarkUpdated(_that);case LoLoading():
return loLoading(_that);case LoError():
return loError(_that);case EmptySearch():
return emptySearch(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial<T> value)?  initial,TResult? Function( Loading<T> value)?  loading,TResult? Function( Loaded<T> value)?  loaded,TResult? Function( EmptyInput<T> value)?  emptyInput,TResult? Function( Success<T> value)?  success,TResult? Function( Error<T> value)?  error,TResult? Function( BookmarkUpdated<T> value)?  bookmarkUpdated,TResult? Function( LoLoading<T> value)?  loLoading,TResult? Function( LoError<T> value)?  loError,TResult? Function( EmptySearch<T> value)?  emptySearch,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case EmptyInput() when emptyInput != null:
return emptyInput(_that);case Success() when success != null:
return success(_that);case Error() when error != null:
return error(_that);case BookmarkUpdated() when bookmarkUpdated != null:
return bookmarkUpdated(_that);case LoLoading() when loLoading != null:
return loLoading(_that);case LoError() when loError != null:
return loError(_that);case EmptySearch() when emptySearch != null:
return emptySearch(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  loaded,TResult Function()?  emptyInput,TResult Function( T data)?  success,TResult Function( String message)?  error,TResult Function( int timestamp)?  bookmarkUpdated,TResult Function( String id)?  loLoading,TResult Function( String id)?  loError,TResult Function()?  emptySearch,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case Loaded() when loaded != null:
return loaded();case EmptyInput() when emptyInput != null:
return emptyInput();case Success() when success != null:
return success(_that.data);case Error() when error != null:
return error(_that.message);case BookmarkUpdated() when bookmarkUpdated != null:
return bookmarkUpdated(_that.timestamp);case LoLoading() when loLoading != null:
return loLoading(_that.id);case LoError() when loError != null:
return loError(_that.id);case EmptySearch() when emptySearch != null:
return emptySearch();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  loaded,required TResult Function()  emptyInput,required TResult Function( T data)  success,required TResult Function( String message)  error,required TResult Function( int timestamp)  bookmarkUpdated,required TResult Function( String id)  loLoading,required TResult Function( String id)  loError,required TResult Function()  emptySearch,}) {final _that = this;
switch (_that) {
case Initial():
return initial();case Loading():
return loading();case Loaded():
return loaded();case EmptyInput():
return emptyInput();case Success():
return success(_that.data);case Error():
return error(_that.message);case BookmarkUpdated():
return bookmarkUpdated(_that.timestamp);case LoLoading():
return loLoading(_that.id);case LoError():
return loError(_that.id);case EmptySearch():
return emptySearch();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  loaded,TResult? Function()?  emptyInput,TResult? Function( T data)?  success,TResult? Function( String message)?  error,TResult? Function( int timestamp)?  bookmarkUpdated,TResult? Function( String id)?  loLoading,TResult? Function( String id)?  loError,TResult? Function()?  emptySearch,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case Loaded() when loaded != null:
return loaded();case EmptyInput() when emptyInput != null:
return emptyInput();case Success() when success != null:
return success(_that.data);case Error() when error != null:
return error(_that.message);case BookmarkUpdated() when bookmarkUpdated != null:
return bookmarkUpdated(_that.timestamp);case LoLoading() when loLoading != null:
return loLoading(_that.id);case LoError() when loError != null:
return loError(_that.id);case EmptySearch() when emptySearch != null:
return emptySearch();case _:
  return null;

}
}

}

/// @nodoc


class Initial<T> implements BookmarksStates<T> {
  const Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BookmarksStates<$T>.initial()';
}


}




/// @nodoc


class Loading<T> implements BookmarksStates<T> {
  const Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BookmarksStates<$T>.loading()';
}


}




/// @nodoc


class Loaded<T> implements BookmarksStates<T> {
  const Loaded();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loaded<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BookmarksStates<$T>.loaded()';
}


}




/// @nodoc


class EmptyInput<T> implements BookmarksStates<T> {
  const EmptyInput();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptyInput<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BookmarksStates<$T>.emptyInput()';
}


}




/// @nodoc


class Success<T> implements BookmarksStates<T> {
  const Success(this.data);
  

 final  T data;

/// Create a copy of BookmarksStates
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
  return 'BookmarksStates<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessCopyWith<T,$Res> implements $BookmarksStatesCopyWith<T, $Res> {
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

/// Create a copy of BookmarksStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(Success<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class Error<T> implements BookmarksStates<T> {
  const Error({required this.message});
  

 final  String message;

/// Create a copy of BookmarksStates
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
  return 'BookmarksStates<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorCopyWith<T,$Res> implements $BookmarksStatesCopyWith<T, $Res> {
  factory $ErrorCopyWith(Error<T> value, $Res Function(Error<T>) _then) = _$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorCopyWithImpl<T,$Res>
    implements $ErrorCopyWith<T, $Res> {
  _$ErrorCopyWithImpl(this._self, this._then);

  final Error<T> _self;
  final $Res Function(Error<T>) _then;

/// Create a copy of BookmarksStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(Error<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class BookmarkUpdated<T> implements BookmarksStates<T> {
  const BookmarkUpdated({this.timestamp = 0});
  

@JsonKey() final  int timestamp;

/// Create a copy of BookmarksStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookmarkUpdatedCopyWith<T, BookmarkUpdated<T>> get copyWith => _$BookmarkUpdatedCopyWithImpl<T, BookmarkUpdated<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookmarkUpdated<T>&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}


@override
int get hashCode => Object.hash(runtimeType,timestamp);

@override
String toString() {
  return 'BookmarksStates<$T>.bookmarkUpdated(timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class $BookmarkUpdatedCopyWith<T,$Res> implements $BookmarksStatesCopyWith<T, $Res> {
  factory $BookmarkUpdatedCopyWith(BookmarkUpdated<T> value, $Res Function(BookmarkUpdated<T>) _then) = _$BookmarkUpdatedCopyWithImpl;
@useResult
$Res call({
 int timestamp
});




}
/// @nodoc
class _$BookmarkUpdatedCopyWithImpl<T,$Res>
    implements $BookmarkUpdatedCopyWith<T, $Res> {
  _$BookmarkUpdatedCopyWithImpl(this._self, this._then);

  final BookmarkUpdated<T> _self;
  final $Res Function(BookmarkUpdated<T>) _then;

/// Create a copy of BookmarksStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? timestamp = null,}) {
  return _then(BookmarkUpdated<T>(
timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class LoLoading<T> implements BookmarksStates<T> {
  const LoLoading(this.id);
  

 final  String id;

/// Create a copy of BookmarksStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoLoadingCopyWith<T, LoLoading<T>> get copyWith => _$LoLoadingCopyWithImpl<T, LoLoading<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoLoading<T>&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'BookmarksStates<$T>.loLoading(id: $id)';
}


}

/// @nodoc
abstract mixin class $LoLoadingCopyWith<T,$Res> implements $BookmarksStatesCopyWith<T, $Res> {
  factory $LoLoadingCopyWith(LoLoading<T> value, $Res Function(LoLoading<T>) _then) = _$LoLoadingCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$LoLoadingCopyWithImpl<T,$Res>
    implements $LoLoadingCopyWith<T, $Res> {
  _$LoLoadingCopyWithImpl(this._self, this._then);

  final LoLoading<T> _self;
  final $Res Function(LoLoading<T>) _then;

/// Create a copy of BookmarksStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(LoLoading<T>(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LoError<T> implements BookmarksStates<T> {
  const LoError(this.id);
  

 final  String id;

/// Create a copy of BookmarksStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoErrorCopyWith<T, LoError<T>> get copyWith => _$LoErrorCopyWithImpl<T, LoError<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoError<T>&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'BookmarksStates<$T>.loError(id: $id)';
}


}

/// @nodoc
abstract mixin class $LoErrorCopyWith<T,$Res> implements $BookmarksStatesCopyWith<T, $Res> {
  factory $LoErrorCopyWith(LoError<T> value, $Res Function(LoError<T>) _then) = _$LoErrorCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$LoErrorCopyWithImpl<T,$Res>
    implements $LoErrorCopyWith<T, $Res> {
  _$LoErrorCopyWithImpl(this._self, this._then);

  final LoError<T> _self;
  final $Res Function(LoError<T>) _then;

/// Create a copy of BookmarksStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(LoError<T>(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class EmptySearch<T> implements BookmarksStates<T> {
  const EmptySearch();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptySearch<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BookmarksStates<$T>.emptySearch()';
}


}




// dart format on
