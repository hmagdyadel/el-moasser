// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'general_analytics_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GeneralAnalyticsStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GeneralAnalyticsStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GeneralAnalyticsStates<$T>()';
}


}

/// @nodoc
class $GeneralAnalyticsStatesCopyWith<T,$Res>  {
$GeneralAnalyticsStatesCopyWith(GeneralAnalyticsStates<T> _, $Res Function(GeneralAnalyticsStates<T>) __);
}


/// Adds pattern-matching-related methods to [GeneralAnalyticsStates].
extension GeneralAnalyticsStatesPatterns<T> on GeneralAnalyticsStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial<T> value)?  initial,TResult Function( Loading<T> value)?  loading,TResult Function( EmptySubject<T> value)?  emptySubject,TResult Function( Success<T> value)?  success,TResult Function( Error<T> value)?  error,TResult Function( LoadingLastActivities<T> value)?  loadingLastActivities,TResult Function( EmptyInputLastActivities<T> value)?  emptyInputLastActivities,TResult Function( SuccessLastActivities<T> value)?  successLastActivities,TResult Function( ErrorLastActivities<T> value)?  errorLastActivities,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case EmptySubject() when emptySubject != null:
return emptySubject(_that);case Success() when success != null:
return success(_that);case Error() when error != null:
return error(_that);case LoadingLastActivities() when loadingLastActivities != null:
return loadingLastActivities(_that);case EmptyInputLastActivities() when emptyInputLastActivities != null:
return emptyInputLastActivities(_that);case SuccessLastActivities() when successLastActivities != null:
return successLastActivities(_that);case ErrorLastActivities() when errorLastActivities != null:
return errorLastActivities(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial<T> value)  initial,required TResult Function( Loading<T> value)  loading,required TResult Function( EmptySubject<T> value)  emptySubject,required TResult Function( Success<T> value)  success,required TResult Function( Error<T> value)  error,required TResult Function( LoadingLastActivities<T> value)  loadingLastActivities,required TResult Function( EmptyInputLastActivities<T> value)  emptyInputLastActivities,required TResult Function( SuccessLastActivities<T> value)  successLastActivities,required TResult Function( ErrorLastActivities<T> value)  errorLastActivities,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case Loading():
return loading(_that);case EmptySubject():
return emptySubject(_that);case Success():
return success(_that);case Error():
return error(_that);case LoadingLastActivities():
return loadingLastActivities(_that);case EmptyInputLastActivities():
return emptyInputLastActivities(_that);case SuccessLastActivities():
return successLastActivities(_that);case ErrorLastActivities():
return errorLastActivities(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial<T> value)?  initial,TResult? Function( Loading<T> value)?  loading,TResult? Function( EmptySubject<T> value)?  emptySubject,TResult? Function( Success<T> value)?  success,TResult? Function( Error<T> value)?  error,TResult? Function( LoadingLastActivities<T> value)?  loadingLastActivities,TResult? Function( EmptyInputLastActivities<T> value)?  emptyInputLastActivities,TResult? Function( SuccessLastActivities<T> value)?  successLastActivities,TResult? Function( ErrorLastActivities<T> value)?  errorLastActivities,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case EmptySubject() when emptySubject != null:
return emptySubject(_that);case Success() when success != null:
return success(_that);case Error() when error != null:
return error(_that);case LoadingLastActivities() when loadingLastActivities != null:
return loadingLastActivities(_that);case EmptyInputLastActivities() when emptyInputLastActivities != null:
return emptyInputLastActivities(_that);case SuccessLastActivities() when successLastActivities != null:
return successLastActivities(_that);case ErrorLastActivities() when errorLastActivities != null:
return errorLastActivities(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  emptySubject,TResult Function( T data)?  success,TResult Function( String message)?  error,TResult Function()?  loadingLastActivities,TResult Function()?  emptyInputLastActivities,TResult Function( T data)?  successLastActivities,TResult Function( String message)?  errorLastActivities,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case EmptySubject() when emptySubject != null:
return emptySubject();case Success() when success != null:
return success(_that.data);case Error() when error != null:
return error(_that.message);case LoadingLastActivities() when loadingLastActivities != null:
return loadingLastActivities();case EmptyInputLastActivities() when emptyInputLastActivities != null:
return emptyInputLastActivities();case SuccessLastActivities() when successLastActivities != null:
return successLastActivities(_that.data);case ErrorLastActivities() when errorLastActivities != null:
return errorLastActivities(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  emptySubject,required TResult Function( T data)  success,required TResult Function( String message)  error,required TResult Function()  loadingLastActivities,required TResult Function()  emptyInputLastActivities,required TResult Function( T data)  successLastActivities,required TResult Function( String message)  errorLastActivities,}) {final _that = this;
switch (_that) {
case Initial():
return initial();case Loading():
return loading();case EmptySubject():
return emptySubject();case Success():
return success(_that.data);case Error():
return error(_that.message);case LoadingLastActivities():
return loadingLastActivities();case EmptyInputLastActivities():
return emptyInputLastActivities();case SuccessLastActivities():
return successLastActivities(_that.data);case ErrorLastActivities():
return errorLastActivities(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  emptySubject,TResult? Function( T data)?  success,TResult? Function( String message)?  error,TResult? Function()?  loadingLastActivities,TResult? Function()?  emptyInputLastActivities,TResult? Function( T data)?  successLastActivities,TResult? Function( String message)?  errorLastActivities,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case EmptySubject() when emptySubject != null:
return emptySubject();case Success() when success != null:
return success(_that.data);case Error() when error != null:
return error(_that.message);case LoadingLastActivities() when loadingLastActivities != null:
return loadingLastActivities();case EmptyInputLastActivities() when emptyInputLastActivities != null:
return emptyInputLastActivities();case SuccessLastActivities() when successLastActivities != null:
return successLastActivities(_that.data);case ErrorLastActivities() when errorLastActivities != null:
return errorLastActivities(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class Initial<T> implements GeneralAnalyticsStates<T> {
  const Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GeneralAnalyticsStates<$T>.initial()';
}


}




/// @nodoc


class Loading<T> implements GeneralAnalyticsStates<T> {
  const Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GeneralAnalyticsStates<$T>.loading()';
}


}




/// @nodoc


class EmptySubject<T> implements GeneralAnalyticsStates<T> {
  const EmptySubject();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptySubject<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GeneralAnalyticsStates<$T>.emptySubject()';
}


}




/// @nodoc


class Success<T> implements GeneralAnalyticsStates<T> {
  const Success(this.data);
  

 final  T data;

/// Create a copy of GeneralAnalyticsStates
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
  return 'GeneralAnalyticsStates<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessCopyWith<T,$Res> implements $GeneralAnalyticsStatesCopyWith<T, $Res> {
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

/// Create a copy of GeneralAnalyticsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(Success<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class Error<T> implements GeneralAnalyticsStates<T> {
  const Error({required this.message});
  

 final  String message;

/// Create a copy of GeneralAnalyticsStates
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
  return 'GeneralAnalyticsStates<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorCopyWith<T,$Res> implements $GeneralAnalyticsStatesCopyWith<T, $Res> {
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

/// Create a copy of GeneralAnalyticsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(Error<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LoadingLastActivities<T> implements GeneralAnalyticsStates<T> {
  const LoadingLastActivities();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingLastActivities<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GeneralAnalyticsStates<$T>.loadingLastActivities()';
}


}




/// @nodoc


class EmptyInputLastActivities<T> implements GeneralAnalyticsStates<T> {
  const EmptyInputLastActivities();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptyInputLastActivities<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GeneralAnalyticsStates<$T>.emptyInputLastActivities()';
}


}




/// @nodoc


class SuccessLastActivities<T> implements GeneralAnalyticsStates<T> {
  const SuccessLastActivities(this.data);
  

 final  T data;

/// Create a copy of GeneralAnalyticsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessLastActivitiesCopyWith<T, SuccessLastActivities<T>> get copyWith => _$SuccessLastActivitiesCopyWithImpl<T, SuccessLastActivities<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessLastActivities<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'GeneralAnalyticsStates<$T>.successLastActivities(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessLastActivitiesCopyWith<T,$Res> implements $GeneralAnalyticsStatesCopyWith<T, $Res> {
  factory $SuccessLastActivitiesCopyWith(SuccessLastActivities<T> value, $Res Function(SuccessLastActivities<T>) _then) = _$SuccessLastActivitiesCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessLastActivitiesCopyWithImpl<T,$Res>
    implements $SuccessLastActivitiesCopyWith<T, $Res> {
  _$SuccessLastActivitiesCopyWithImpl(this._self, this._then);

  final SuccessLastActivities<T> _self;
  final $Res Function(SuccessLastActivities<T>) _then;

/// Create a copy of GeneralAnalyticsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessLastActivities<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class ErrorLastActivities<T> implements GeneralAnalyticsStates<T> {
  const ErrorLastActivities({required this.message});
  

 final  String message;

/// Create a copy of GeneralAnalyticsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorLastActivitiesCopyWith<T, ErrorLastActivities<T>> get copyWith => _$ErrorLastActivitiesCopyWithImpl<T, ErrorLastActivities<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorLastActivities<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'GeneralAnalyticsStates<$T>.errorLastActivities(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorLastActivitiesCopyWith<T,$Res> implements $GeneralAnalyticsStatesCopyWith<T, $Res> {
  factory $ErrorLastActivitiesCopyWith(ErrorLastActivities<T> value, $Res Function(ErrorLastActivities<T>) _then) = _$ErrorLastActivitiesCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorLastActivitiesCopyWithImpl<T,$Res>
    implements $ErrorLastActivitiesCopyWith<T, $Res> {
  _$ErrorLastActivitiesCopyWithImpl(this._self, this._then);

  final ErrorLastActivities<T> _self;
  final $Res Function(ErrorLastActivities<T>) _then;

/// Create a copy of GeneralAnalyticsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorLastActivities<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
