// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'homework_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeworkStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeworkStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeworkStates<$T>()';
}


}

/// @nodoc
class $HomeworkStatesCopyWith<T,$Res>  {
$HomeworkStatesCopyWith(HomeworkStates<T> _, $Res Function(HomeworkStates<T>) __);
}


/// Adds pattern-matching-related methods to [HomeworkStates].
extension HomeworkStatesPatterns<T> on HomeworkStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InitialHomework<T> value)?  initial,TResult Function( LoadingHomework<T> value)?  loading,TResult Function( LoadedHomework<T> value)?  loaded,TResult Function( SuccessHomework<T> value)?  success,TResult Function( ErrorHomework<T> value)?  error,TResult Function( CreateSuccessHomework<T> value)?  createSuccess,TResult Function( LoadingMoreHomework<T> value)?  loadingMore,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InitialHomework() when initial != null:
return initial(_that);case LoadingHomework() when loading != null:
return loading(_that);case LoadedHomework() when loaded != null:
return loaded(_that);case SuccessHomework() when success != null:
return success(_that);case ErrorHomework() when error != null:
return error(_that);case CreateSuccessHomework() when createSuccess != null:
return createSuccess(_that);case LoadingMoreHomework() when loadingMore != null:
return loadingMore(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InitialHomework<T> value)  initial,required TResult Function( LoadingHomework<T> value)  loading,required TResult Function( LoadedHomework<T> value)  loaded,required TResult Function( SuccessHomework<T> value)  success,required TResult Function( ErrorHomework<T> value)  error,required TResult Function( CreateSuccessHomework<T> value)  createSuccess,required TResult Function( LoadingMoreHomework<T> value)  loadingMore,}){
final _that = this;
switch (_that) {
case InitialHomework():
return initial(_that);case LoadingHomework():
return loading(_that);case LoadedHomework():
return loaded(_that);case SuccessHomework():
return success(_that);case ErrorHomework():
return error(_that);case CreateSuccessHomework():
return createSuccess(_that);case LoadingMoreHomework():
return loadingMore(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InitialHomework<T> value)?  initial,TResult? Function( LoadingHomework<T> value)?  loading,TResult? Function( LoadedHomework<T> value)?  loaded,TResult? Function( SuccessHomework<T> value)?  success,TResult? Function( ErrorHomework<T> value)?  error,TResult? Function( CreateSuccessHomework<T> value)?  createSuccess,TResult? Function( LoadingMoreHomework<T> value)?  loadingMore,}){
final _that = this;
switch (_that) {
case InitialHomework() when initial != null:
return initial(_that);case LoadingHomework() when loading != null:
return loading(_that);case LoadedHomework() when loaded != null:
return loaded(_that);case SuccessHomework() when success != null:
return success(_that);case ErrorHomework() when error != null:
return error(_that);case CreateSuccessHomework() when createSuccess != null:
return createSuccess(_that);case LoadingMoreHomework() when loadingMore != null:
return loadingMore(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  loaded,TResult Function( T data)?  success,TResult Function( String message)?  error,TResult Function()?  createSuccess,TResult Function()?  loadingMore,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InitialHomework() when initial != null:
return initial();case LoadingHomework() when loading != null:
return loading();case LoadedHomework() when loaded != null:
return loaded();case SuccessHomework() when success != null:
return success(_that.data);case ErrorHomework() when error != null:
return error(_that.message);case CreateSuccessHomework() when createSuccess != null:
return createSuccess();case LoadingMoreHomework() when loadingMore != null:
return loadingMore();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  loaded,required TResult Function( T data)  success,required TResult Function( String message)  error,required TResult Function()  createSuccess,required TResult Function()  loadingMore,}) {final _that = this;
switch (_that) {
case InitialHomework():
return initial();case LoadingHomework():
return loading();case LoadedHomework():
return loaded();case SuccessHomework():
return success(_that.data);case ErrorHomework():
return error(_that.message);case CreateSuccessHomework():
return createSuccess();case LoadingMoreHomework():
return loadingMore();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  loaded,TResult? Function( T data)?  success,TResult? Function( String message)?  error,TResult? Function()?  createSuccess,TResult? Function()?  loadingMore,}) {final _that = this;
switch (_that) {
case InitialHomework() when initial != null:
return initial();case LoadingHomework() when loading != null:
return loading();case LoadedHomework() when loaded != null:
return loaded();case SuccessHomework() when success != null:
return success(_that.data);case ErrorHomework() when error != null:
return error(_that.message);case CreateSuccessHomework() when createSuccess != null:
return createSuccess();case LoadingMoreHomework() when loadingMore != null:
return loadingMore();case _:
  return null;

}
}

}

/// @nodoc


class InitialHomework<T> implements HomeworkStates<T> {
  const InitialHomework();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InitialHomework<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeworkStates<$T>.initial()';
}


}




/// @nodoc


class LoadingHomework<T> implements HomeworkStates<T> {
  const LoadingHomework();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingHomework<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeworkStates<$T>.loading()';
}


}




/// @nodoc


class LoadedHomework<T> implements HomeworkStates<T> {
  const LoadedHomework();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadedHomework<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeworkStates<$T>.loaded()';
}


}




/// @nodoc


class SuccessHomework<T> implements HomeworkStates<T> {
  const SuccessHomework(this.data);
  

 final  T data;

/// Create a copy of HomeworkStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessHomeworkCopyWith<T, SuccessHomework<T>> get copyWith => _$SuccessHomeworkCopyWithImpl<T, SuccessHomework<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessHomework<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'HomeworkStates<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessHomeworkCopyWith<T,$Res> implements $HomeworkStatesCopyWith<T, $Res> {
  factory $SuccessHomeworkCopyWith(SuccessHomework<T> value, $Res Function(SuccessHomework<T>) _then) = _$SuccessHomeworkCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessHomeworkCopyWithImpl<T,$Res>
    implements $SuccessHomeworkCopyWith<T, $Res> {
  _$SuccessHomeworkCopyWithImpl(this._self, this._then);

  final SuccessHomework<T> _self;
  final $Res Function(SuccessHomework<T>) _then;

/// Create a copy of HomeworkStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessHomework<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class ErrorHomework<T> implements HomeworkStates<T> {
  const ErrorHomework({required this.message});
  

 final  String message;

/// Create a copy of HomeworkStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorHomeworkCopyWith<T, ErrorHomework<T>> get copyWith => _$ErrorHomeworkCopyWithImpl<T, ErrorHomework<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorHomework<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'HomeworkStates<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorHomeworkCopyWith<T,$Res> implements $HomeworkStatesCopyWith<T, $Res> {
  factory $ErrorHomeworkCopyWith(ErrorHomework<T> value, $Res Function(ErrorHomework<T>) _then) = _$ErrorHomeworkCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorHomeworkCopyWithImpl<T,$Res>
    implements $ErrorHomeworkCopyWith<T, $Res> {
  _$ErrorHomeworkCopyWithImpl(this._self, this._then);

  final ErrorHomework<T> _self;
  final $Res Function(ErrorHomework<T>) _then;

/// Create a copy of HomeworkStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorHomework<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CreateSuccessHomework<T> implements HomeworkStates<T> {
  const CreateSuccessHomework();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateSuccessHomework<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeworkStates<$T>.createSuccess()';
}


}




/// @nodoc


class LoadingMoreHomework<T> implements HomeworkStates<T> {
  const LoadingMoreHomework();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingMoreHomework<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeworkStates<$T>.loadingMore()';
}


}




// dart format on
