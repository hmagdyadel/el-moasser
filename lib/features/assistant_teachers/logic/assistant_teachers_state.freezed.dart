// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'assistant_teachers_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AssistantTeachersState<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssistantTeachersState<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AssistantTeachersState<$T>()';
}


}

/// @nodoc
class $AssistantTeachersStateCopyWith<T,$Res>  {
$AssistantTeachersStateCopyWith(AssistantTeachersState<T> _, $Res Function(AssistantTeachersState<T>) __);
}


/// Adds pattern-matching-related methods to [AssistantTeachersState].
extension AssistantTeachersStatePatterns<T> on AssistantTeachersState<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial<T> value)?  initial,TResult Function( Loading<T> value)?  loading,TResult Function( Loaded<T> value)?  loaded,TResult Function( Empty<T> value)?  empty,TResult Function( SearchLoading<T> value)?  searchLoading,TResult Function( SearchSuccess<T> value)?  searchSuccess,TResult Function( AddSuccess<T> value)?  addSuccess,TResult Function( DeleteSuccess<T> value)?  deleteSuccess,TResult Function( Error<T> value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case Empty() when empty != null:
return empty(_that);case SearchLoading() when searchLoading != null:
return searchLoading(_that);case SearchSuccess() when searchSuccess != null:
return searchSuccess(_that);case AddSuccess() when addSuccess != null:
return addSuccess(_that);case DeleteSuccess() when deleteSuccess != null:
return deleteSuccess(_that);case Error() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial<T> value)  initial,required TResult Function( Loading<T> value)  loading,required TResult Function( Loaded<T> value)  loaded,required TResult Function( Empty<T> value)  empty,required TResult Function( SearchLoading<T> value)  searchLoading,required TResult Function( SearchSuccess<T> value)  searchSuccess,required TResult Function( AddSuccess<T> value)  addSuccess,required TResult Function( DeleteSuccess<T> value)  deleteSuccess,required TResult Function( Error<T> value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case Loading():
return loading(_that);case Loaded():
return loaded(_that);case Empty():
return empty(_that);case SearchLoading():
return searchLoading(_that);case SearchSuccess():
return searchSuccess(_that);case AddSuccess():
return addSuccess(_that);case DeleteSuccess():
return deleteSuccess(_that);case Error():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial<T> value)?  initial,TResult? Function( Loading<T> value)?  loading,TResult? Function( Loaded<T> value)?  loaded,TResult? Function( Empty<T> value)?  empty,TResult? Function( SearchLoading<T> value)?  searchLoading,TResult? Function( SearchSuccess<T> value)?  searchSuccess,TResult? Function( AddSuccess<T> value)?  addSuccess,TResult? Function( DeleteSuccess<T> value)?  deleteSuccess,TResult? Function( Error<T> value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Loaded() when loaded != null:
return loaded(_that);case Empty() when empty != null:
return empty(_that);case SearchLoading() when searchLoading != null:
return searchLoading(_that);case SearchSuccess() when searchSuccess != null:
return searchSuccess(_that);case AddSuccess() when addSuccess != null:
return addSuccess(_that);case DeleteSuccess() when deleteSuccess != null:
return deleteSuccess(_that);case Error() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( T data)?  loaded,TResult Function()?  empty,TResult Function()?  searchLoading,TResult Function( T data)?  searchSuccess,TResult Function( T data)?  addSuccess,TResult Function( T data)?  deleteSuccess,TResult Function( ApiErrorModel error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case Loaded() when loaded != null:
return loaded(_that.data);case Empty() when empty != null:
return empty();case SearchLoading() when searchLoading != null:
return searchLoading();case SearchSuccess() when searchSuccess != null:
return searchSuccess(_that.data);case AddSuccess() when addSuccess != null:
return addSuccess(_that.data);case DeleteSuccess() when deleteSuccess != null:
return deleteSuccess(_that.data);case Error() when error != null:
return error(_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( T data)  loaded,required TResult Function()  empty,required TResult Function()  searchLoading,required TResult Function( T data)  searchSuccess,required TResult Function( T data)  addSuccess,required TResult Function( T data)  deleteSuccess,required TResult Function( ApiErrorModel error)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case Loading():
return loading();case Loaded():
return loaded(_that.data);case Empty():
return empty();case SearchLoading():
return searchLoading();case SearchSuccess():
return searchSuccess(_that.data);case AddSuccess():
return addSuccess(_that.data);case DeleteSuccess():
return deleteSuccess(_that.data);case Error():
return error(_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( T data)?  loaded,TResult? Function()?  empty,TResult? Function()?  searchLoading,TResult? Function( T data)?  searchSuccess,TResult? Function( T data)?  addSuccess,TResult? Function( T data)?  deleteSuccess,TResult? Function( ApiErrorModel error)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case Loaded() when loaded != null:
return loaded(_that.data);case Empty() when empty != null:
return empty();case SearchLoading() when searchLoading != null:
return searchLoading();case SearchSuccess() when searchSuccess != null:
return searchSuccess(_that.data);case AddSuccess() when addSuccess != null:
return addSuccess(_that.data);case DeleteSuccess() when deleteSuccess != null:
return deleteSuccess(_that.data);case Error() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _Initial<T> implements AssistantTeachersState<T> {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AssistantTeachersState<$T>.initial()';
}


}




/// @nodoc


class Loading<T> implements AssistantTeachersState<T> {
  const Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AssistantTeachersState<$T>.loading()';
}


}




/// @nodoc


class Loaded<T> implements AssistantTeachersState<T> {
  const Loaded(this.data);
  

 final  T data;

/// Create a copy of AssistantTeachersState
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
  return 'AssistantTeachersState<$T>.loaded(data: $data)';
}


}

/// @nodoc
abstract mixin class $LoadedCopyWith<T,$Res> implements $AssistantTeachersStateCopyWith<T, $Res> {
  factory $LoadedCopyWith(Loaded<T> value, $Res Function(Loaded<T>) _then) = _$LoadedCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$LoadedCopyWithImpl<T,$Res>
    implements $LoadedCopyWith<T, $Res> {
  _$LoadedCopyWithImpl(this._self, this._then);

  final Loaded<T> _self;
  final $Res Function(Loaded<T>) _then;

/// Create a copy of AssistantTeachersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(Loaded<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class Empty<T> implements AssistantTeachersState<T> {
  const Empty();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Empty<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AssistantTeachersState<$T>.empty()';
}


}




/// @nodoc


class SearchLoading<T> implements AssistantTeachersState<T> {
  const SearchLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchLoading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AssistantTeachersState<$T>.searchLoading()';
}


}




/// @nodoc


class SearchSuccess<T> implements AssistantTeachersState<T> {
  const SearchSuccess(this.data);
  

 final  T data;

/// Create a copy of AssistantTeachersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchSuccessCopyWith<T, SearchSuccess<T>> get copyWith => _$SearchSuccessCopyWithImpl<T, SearchSuccess<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchSuccess<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'AssistantTeachersState<$T>.searchSuccess(data: $data)';
}


}

/// @nodoc
abstract mixin class $SearchSuccessCopyWith<T,$Res> implements $AssistantTeachersStateCopyWith<T, $Res> {
  factory $SearchSuccessCopyWith(SearchSuccess<T> value, $Res Function(SearchSuccess<T>) _then) = _$SearchSuccessCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SearchSuccessCopyWithImpl<T,$Res>
    implements $SearchSuccessCopyWith<T, $Res> {
  _$SearchSuccessCopyWithImpl(this._self, this._then);

  final SearchSuccess<T> _self;
  final $Res Function(SearchSuccess<T>) _then;

/// Create a copy of AssistantTeachersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SearchSuccess<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class AddSuccess<T> implements AssistantTeachersState<T> {
  const AddSuccess(this.data);
  

 final  T data;

/// Create a copy of AssistantTeachersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddSuccessCopyWith<T, AddSuccess<T>> get copyWith => _$AddSuccessCopyWithImpl<T, AddSuccess<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddSuccess<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'AssistantTeachersState<$T>.addSuccess(data: $data)';
}


}

/// @nodoc
abstract mixin class $AddSuccessCopyWith<T,$Res> implements $AssistantTeachersStateCopyWith<T, $Res> {
  factory $AddSuccessCopyWith(AddSuccess<T> value, $Res Function(AddSuccess<T>) _then) = _$AddSuccessCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$AddSuccessCopyWithImpl<T,$Res>
    implements $AddSuccessCopyWith<T, $Res> {
  _$AddSuccessCopyWithImpl(this._self, this._then);

  final AddSuccess<T> _self;
  final $Res Function(AddSuccess<T>) _then;

/// Create a copy of AssistantTeachersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(AddSuccess<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class DeleteSuccess<T> implements AssistantTeachersState<T> {
  const DeleteSuccess(this.data);
  

 final  T data;

/// Create a copy of AssistantTeachersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteSuccessCopyWith<T, DeleteSuccess<T>> get copyWith => _$DeleteSuccessCopyWithImpl<T, DeleteSuccess<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteSuccess<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'AssistantTeachersState<$T>.deleteSuccess(data: $data)';
}


}

/// @nodoc
abstract mixin class $DeleteSuccessCopyWith<T,$Res> implements $AssistantTeachersStateCopyWith<T, $Res> {
  factory $DeleteSuccessCopyWith(DeleteSuccess<T> value, $Res Function(DeleteSuccess<T>) _then) = _$DeleteSuccessCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$DeleteSuccessCopyWithImpl<T,$Res>
    implements $DeleteSuccessCopyWith<T, $Res> {
  _$DeleteSuccessCopyWithImpl(this._self, this._then);

  final DeleteSuccess<T> _self;
  final $Res Function(DeleteSuccess<T>) _then;

/// Create a copy of AssistantTeachersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(DeleteSuccess<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class Error<T> implements AssistantTeachersState<T> {
  const Error({required this.error});
  

 final  ApiErrorModel error;

/// Create a copy of AssistantTeachersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorCopyWith<T, Error<T>> get copyWith => _$ErrorCopyWithImpl<T, Error<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Error<T>&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'AssistantTeachersState<$T>.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $ErrorCopyWith<T,$Res> implements $AssistantTeachersStateCopyWith<T, $Res> {
  factory $ErrorCopyWith(Error<T> value, $Res Function(Error<T>) _then) = _$ErrorCopyWithImpl;
@useResult
$Res call({
 ApiErrorModel error
});




}
/// @nodoc
class _$ErrorCopyWithImpl<T,$Res>
    implements $ErrorCopyWith<T, $Res> {
  _$ErrorCopyWithImpl(this._self, this._then);

  final Error<T> _self;
  final $Res Function(Error<T>) _then;

/// Create a copy of AssistantTeachersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(Error<T>(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ApiErrorModel,
  ));
}


}

// dart format on
