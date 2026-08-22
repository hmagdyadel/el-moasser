// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exams_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExamsStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExamsStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExamsStates<$T>()';
}


}

/// @nodoc
class $ExamsStatesCopyWith<T,$Res>  {
$ExamsStatesCopyWith(ExamsStates<T> _, $Res Function(ExamsStates<T>) __);
}


/// Adds pattern-matching-related methods to [ExamsStates].
extension ExamsStatesPatterns<T> on ExamsStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InitialExams<T> value)?  initial,TResult Function( LoadingExams<T> value)?  loading,TResult Function( LoadedExams<T> value)?  loaded,TResult Function( SuccessExams<T> value)?  success,TResult Function( CreateSuccessExams<T> value)?  createSuccess,TResult Function( DetailsLoadingExams<T> value)?  detailsLoading,TResult Function( DetailsLoadedExams<T> value)?  detailsLoaded,TResult Function( ErrorExams<T> value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InitialExams() when initial != null:
return initial(_that);case LoadingExams() when loading != null:
return loading(_that);case LoadedExams() when loaded != null:
return loaded(_that);case SuccessExams() when success != null:
return success(_that);case CreateSuccessExams() when createSuccess != null:
return createSuccess(_that);case DetailsLoadingExams() when detailsLoading != null:
return detailsLoading(_that);case DetailsLoadedExams() when detailsLoaded != null:
return detailsLoaded(_that);case ErrorExams() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InitialExams<T> value)  initial,required TResult Function( LoadingExams<T> value)  loading,required TResult Function( LoadedExams<T> value)  loaded,required TResult Function( SuccessExams<T> value)  success,required TResult Function( CreateSuccessExams<T> value)  createSuccess,required TResult Function( DetailsLoadingExams<T> value)  detailsLoading,required TResult Function( DetailsLoadedExams<T> value)  detailsLoaded,required TResult Function( ErrorExams<T> value)  error,}){
final _that = this;
switch (_that) {
case InitialExams():
return initial(_that);case LoadingExams():
return loading(_that);case LoadedExams():
return loaded(_that);case SuccessExams():
return success(_that);case CreateSuccessExams():
return createSuccess(_that);case DetailsLoadingExams():
return detailsLoading(_that);case DetailsLoadedExams():
return detailsLoaded(_that);case ErrorExams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InitialExams<T> value)?  initial,TResult? Function( LoadingExams<T> value)?  loading,TResult? Function( LoadedExams<T> value)?  loaded,TResult? Function( SuccessExams<T> value)?  success,TResult? Function( CreateSuccessExams<T> value)?  createSuccess,TResult? Function( DetailsLoadingExams<T> value)?  detailsLoading,TResult? Function( DetailsLoadedExams<T> value)?  detailsLoaded,TResult? Function( ErrorExams<T> value)?  error,}){
final _that = this;
switch (_that) {
case InitialExams() when initial != null:
return initial(_that);case LoadingExams() when loading != null:
return loading(_that);case LoadedExams() when loaded != null:
return loaded(_that);case SuccessExams() when success != null:
return success(_that);case CreateSuccessExams() when createSuccess != null:
return createSuccess(_that);case DetailsLoadingExams() when detailsLoading != null:
return detailsLoading(_that);case DetailsLoadedExams() when detailsLoaded != null:
return detailsLoaded(_that);case ErrorExams() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  loaded,TResult Function( T data)?  success,TResult Function()?  createSuccess,TResult Function()?  detailsLoading,TResult Function( ExamDetailsModel details)?  detailsLoaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InitialExams() when initial != null:
return initial();case LoadingExams() when loading != null:
return loading();case LoadedExams() when loaded != null:
return loaded();case SuccessExams() when success != null:
return success(_that.data);case CreateSuccessExams() when createSuccess != null:
return createSuccess();case DetailsLoadingExams() when detailsLoading != null:
return detailsLoading();case DetailsLoadedExams() when detailsLoaded != null:
return detailsLoaded(_that.details);case ErrorExams() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  loaded,required TResult Function( T data)  success,required TResult Function()  createSuccess,required TResult Function()  detailsLoading,required TResult Function( ExamDetailsModel details)  detailsLoaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case InitialExams():
return initial();case LoadingExams():
return loading();case LoadedExams():
return loaded();case SuccessExams():
return success(_that.data);case CreateSuccessExams():
return createSuccess();case DetailsLoadingExams():
return detailsLoading();case DetailsLoadedExams():
return detailsLoaded(_that.details);case ErrorExams():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  loaded,TResult? Function( T data)?  success,TResult? Function()?  createSuccess,TResult? Function()?  detailsLoading,TResult? Function( ExamDetailsModel details)?  detailsLoaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case InitialExams() when initial != null:
return initial();case LoadingExams() when loading != null:
return loading();case LoadedExams() when loaded != null:
return loaded();case SuccessExams() when success != null:
return success(_that.data);case CreateSuccessExams() when createSuccess != null:
return createSuccess();case DetailsLoadingExams() when detailsLoading != null:
return detailsLoading();case DetailsLoadedExams() when detailsLoaded != null:
return detailsLoaded(_that.details);case ErrorExams() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class InitialExams<T> implements ExamsStates<T> {
  const InitialExams();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InitialExams<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExamsStates<$T>.initial()';
}


}




/// @nodoc


class LoadingExams<T> implements ExamsStates<T> {
  const LoadingExams();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingExams<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExamsStates<$T>.loading()';
}


}




/// @nodoc


class LoadedExams<T> implements ExamsStates<T> {
  const LoadedExams();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadedExams<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExamsStates<$T>.loaded()';
}


}




/// @nodoc


class SuccessExams<T> implements ExamsStates<T> {
  const SuccessExams(this.data);
  

 final  T data;

/// Create a copy of ExamsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessExamsCopyWith<T, SuccessExams<T>> get copyWith => _$SuccessExamsCopyWithImpl<T, SuccessExams<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessExams<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'ExamsStates<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessExamsCopyWith<T,$Res> implements $ExamsStatesCopyWith<T, $Res> {
  factory $SuccessExamsCopyWith(SuccessExams<T> value, $Res Function(SuccessExams<T>) _then) = _$SuccessExamsCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessExamsCopyWithImpl<T,$Res>
    implements $SuccessExamsCopyWith<T, $Res> {
  _$SuccessExamsCopyWithImpl(this._self, this._then);

  final SuccessExams<T> _self;
  final $Res Function(SuccessExams<T>) _then;

/// Create a copy of ExamsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessExams<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class CreateSuccessExams<T> implements ExamsStates<T> {
  const CreateSuccessExams();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateSuccessExams<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExamsStates<$T>.createSuccess()';
}


}




/// @nodoc


class DetailsLoadingExams<T> implements ExamsStates<T> {
  const DetailsLoadingExams();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailsLoadingExams<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ExamsStates<$T>.detailsLoading()';
}


}




/// @nodoc


class DetailsLoadedExams<T> implements ExamsStates<T> {
  const DetailsLoadedExams(this.details);
  

 final  ExamDetailsModel details;

/// Create a copy of ExamsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetailsLoadedExamsCopyWith<T, DetailsLoadedExams<T>> get copyWith => _$DetailsLoadedExamsCopyWithImpl<T, DetailsLoadedExams<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailsLoadedExams<T>&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode => Object.hash(runtimeType,details);

@override
String toString() {
  return 'ExamsStates<$T>.detailsLoaded(details: $details)';
}


}

/// @nodoc
abstract mixin class $DetailsLoadedExamsCopyWith<T,$Res> implements $ExamsStatesCopyWith<T, $Res> {
  factory $DetailsLoadedExamsCopyWith(DetailsLoadedExams<T> value, $Res Function(DetailsLoadedExams<T>) _then) = _$DetailsLoadedExamsCopyWithImpl;
@useResult
$Res call({
 ExamDetailsModel details
});




}
/// @nodoc
class _$DetailsLoadedExamsCopyWithImpl<T,$Res>
    implements $DetailsLoadedExamsCopyWith<T, $Res> {
  _$DetailsLoadedExamsCopyWithImpl(this._self, this._then);

  final DetailsLoadedExams<T> _self;
  final $Res Function(DetailsLoadedExams<T>) _then;

/// Create a copy of ExamsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(DetailsLoadedExams<T>(
null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as ExamDetailsModel,
  ));
}


}

/// @nodoc


class ErrorExams<T> implements ExamsStates<T> {
  const ErrorExams({required this.message});
  

 final  String message;

/// Create a copy of ExamsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorExamsCopyWith<T, ErrorExams<T>> get copyWith => _$ErrorExamsCopyWithImpl<T, ErrorExams<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorExams<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ExamsStates<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorExamsCopyWith<T,$Res> implements $ExamsStatesCopyWith<T, $Res> {
  factory $ErrorExamsCopyWith(ErrorExams<T> value, $Res Function(ErrorExams<T>) _then) = _$ErrorExamsCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorExamsCopyWithImpl<T,$Res>
    implements $ErrorExamsCopyWith<T, $Res> {
  _$ErrorExamsCopyWithImpl(this._self, this._then);

  final ErrorExams<T> _self;
  final $Res Function(ErrorExams<T>) _then;

/// Create a copy of ExamsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorExams<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
