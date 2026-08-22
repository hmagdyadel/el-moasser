// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scan_subject_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ScanSubjectStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanSubjectStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScanSubjectStates<$T>()';
}


}

/// @nodoc
class $ScanSubjectStatesCopyWith<T,$Res>  {
$ScanSubjectStatesCopyWith(ScanSubjectStates<T> _, $Res Function(ScanSubjectStates<T>) __);
}


/// Adds pattern-matching-related methods to [ScanSubjectStates].
extension ScanSubjectStatesPatterns<T> on ScanSubjectStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ScanInitial<T> value)?  initial,TResult Function( ScanLoading<T> value)?  loading,TResult Function( ScanSuccess<T> value)?  success,TResult Function( ScanError<T> value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ScanInitial() when initial != null:
return initial(_that);case ScanLoading() when loading != null:
return loading(_that);case ScanSuccess() when success != null:
return success(_that);case ScanError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ScanInitial<T> value)  initial,required TResult Function( ScanLoading<T> value)  loading,required TResult Function( ScanSuccess<T> value)  success,required TResult Function( ScanError<T> value)  error,}){
final _that = this;
switch (_that) {
case ScanInitial():
return initial(_that);case ScanLoading():
return loading(_that);case ScanSuccess():
return success(_that);case ScanError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ScanInitial<T> value)?  initial,TResult? Function( ScanLoading<T> value)?  loading,TResult? Function( ScanSuccess<T> value)?  success,TResult? Function( ScanError<T> value)?  error,}){
final _that = this;
switch (_that) {
case ScanInitial() when initial != null:
return initial(_that);case ScanLoading() when loading != null:
return loading(_that);case ScanSuccess() when success != null:
return success(_that);case ScanError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( T data)?  success,TResult Function( ApiErrorModel error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ScanInitial() when initial != null:
return initial();case ScanLoading() when loading != null:
return loading();case ScanSuccess() when success != null:
return success(_that.data);case ScanError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( T data)  success,required TResult Function( ApiErrorModel error)  error,}) {final _that = this;
switch (_that) {
case ScanInitial():
return initial();case ScanLoading():
return loading();case ScanSuccess():
return success(_that.data);case ScanError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( T data)?  success,TResult? Function( ApiErrorModel error)?  error,}) {final _that = this;
switch (_that) {
case ScanInitial() when initial != null:
return initial();case ScanLoading() when loading != null:
return loading();case ScanSuccess() when success != null:
return success(_that.data);case ScanError() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class ScanInitial<T> implements ScanSubjectStates<T> {
  const ScanInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanInitial<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScanSubjectStates<$T>.initial()';
}


}




/// @nodoc


class ScanLoading<T> implements ScanSubjectStates<T> {
  const ScanLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanLoading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScanSubjectStates<$T>.loading()';
}


}




/// @nodoc


class ScanSuccess<T> implements ScanSubjectStates<T> {
  const ScanSuccess(this.data);
  

 final  T data;

/// Create a copy of ScanSubjectStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScanSuccessCopyWith<T, ScanSuccess<T>> get copyWith => _$ScanSuccessCopyWithImpl<T, ScanSuccess<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanSuccess<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'ScanSubjectStates<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $ScanSuccessCopyWith<T,$Res> implements $ScanSubjectStatesCopyWith<T, $Res> {
  factory $ScanSuccessCopyWith(ScanSuccess<T> value, $Res Function(ScanSuccess<T>) _then) = _$ScanSuccessCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$ScanSuccessCopyWithImpl<T,$Res>
    implements $ScanSuccessCopyWith<T, $Res> {
  _$ScanSuccessCopyWithImpl(this._self, this._then);

  final ScanSuccess<T> _self;
  final $Res Function(ScanSuccess<T>) _then;

/// Create a copy of ScanSubjectStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(ScanSuccess<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class ScanError<T> implements ScanSubjectStates<T> {
  const ScanError({required this.error});
  

 final  ApiErrorModel error;

/// Create a copy of ScanSubjectStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScanErrorCopyWith<T, ScanError<T>> get copyWith => _$ScanErrorCopyWithImpl<T, ScanError<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanError<T>&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'ScanSubjectStates<$T>.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $ScanErrorCopyWith<T,$Res> implements $ScanSubjectStatesCopyWith<T, $Res> {
  factory $ScanErrorCopyWith(ScanError<T> value, $Res Function(ScanError<T>) _then) = _$ScanErrorCopyWithImpl;
@useResult
$Res call({
 ApiErrorModel error
});




}
/// @nodoc
class _$ScanErrorCopyWithImpl<T,$Res>
    implements $ScanErrorCopyWith<T, $Res> {
  _$ScanErrorCopyWithImpl(this._self, this._then);

  final ScanError<T> _self;
  final $Res Function(ScanError<T>) _then;

/// Create a copy of ScanSubjectStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(ScanError<T>(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ApiErrorModel,
  ));
}


}

// dart format on
