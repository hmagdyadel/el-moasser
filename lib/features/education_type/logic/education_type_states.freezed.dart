// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'education_type_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EducationTypeStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EducationTypeStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EducationTypeStates<$T>()';
}


}

/// @nodoc
class $EducationTypeStatesCopyWith<T,$Res>  {
$EducationTypeStatesCopyWith(EducationTypeStates<T> _, $Res Function(EducationTypeStates<T>) __);
}


/// Adds pattern-matching-related methods to [EducationTypeStates].
extension EducationTypeStatesPatterns<T> on EducationTypeStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _InitialEducationType<T> value)?  initialEducationType,TResult Function( LoadingEducationType<T> value)?  loadingEducationType,TResult Function( EmptyInputEducationType<T> value)?  emptyInputEducationType,TResult Function( SuccessEducationType<T> value)?  successEducationType,TResult Function( ErrorEducationType<T> value)?  errorEducationType,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InitialEducationType() when initialEducationType != null:
return initialEducationType(_that);case LoadingEducationType() when loadingEducationType != null:
return loadingEducationType(_that);case EmptyInputEducationType() when emptyInputEducationType != null:
return emptyInputEducationType(_that);case SuccessEducationType() when successEducationType != null:
return successEducationType(_that);case ErrorEducationType() when errorEducationType != null:
return errorEducationType(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _InitialEducationType<T> value)  initialEducationType,required TResult Function( LoadingEducationType<T> value)  loadingEducationType,required TResult Function( EmptyInputEducationType<T> value)  emptyInputEducationType,required TResult Function( SuccessEducationType<T> value)  successEducationType,required TResult Function( ErrorEducationType<T> value)  errorEducationType,}){
final _that = this;
switch (_that) {
case _InitialEducationType():
return initialEducationType(_that);case LoadingEducationType():
return loadingEducationType(_that);case EmptyInputEducationType():
return emptyInputEducationType(_that);case SuccessEducationType():
return successEducationType(_that);case ErrorEducationType():
return errorEducationType(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _InitialEducationType<T> value)?  initialEducationType,TResult? Function( LoadingEducationType<T> value)?  loadingEducationType,TResult? Function( EmptyInputEducationType<T> value)?  emptyInputEducationType,TResult? Function( SuccessEducationType<T> value)?  successEducationType,TResult? Function( ErrorEducationType<T> value)?  errorEducationType,}){
final _that = this;
switch (_that) {
case _InitialEducationType() when initialEducationType != null:
return initialEducationType(_that);case LoadingEducationType() when loadingEducationType != null:
return loadingEducationType(_that);case EmptyInputEducationType() when emptyInputEducationType != null:
return emptyInputEducationType(_that);case SuccessEducationType() when successEducationType != null:
return successEducationType(_that);case ErrorEducationType() when errorEducationType != null:
return errorEducationType(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initialEducationType,TResult Function()?  loadingEducationType,TResult Function()?  emptyInputEducationType,TResult Function( T data)?  successEducationType,TResult Function( String message)?  errorEducationType,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InitialEducationType() when initialEducationType != null:
return initialEducationType();case LoadingEducationType() when loadingEducationType != null:
return loadingEducationType();case EmptyInputEducationType() when emptyInputEducationType != null:
return emptyInputEducationType();case SuccessEducationType() when successEducationType != null:
return successEducationType(_that.data);case ErrorEducationType() when errorEducationType != null:
return errorEducationType(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initialEducationType,required TResult Function()  loadingEducationType,required TResult Function()  emptyInputEducationType,required TResult Function( T data)  successEducationType,required TResult Function( String message)  errorEducationType,}) {final _that = this;
switch (_that) {
case _InitialEducationType():
return initialEducationType();case LoadingEducationType():
return loadingEducationType();case EmptyInputEducationType():
return emptyInputEducationType();case SuccessEducationType():
return successEducationType(_that.data);case ErrorEducationType():
return errorEducationType(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initialEducationType,TResult? Function()?  loadingEducationType,TResult? Function()?  emptyInputEducationType,TResult? Function( T data)?  successEducationType,TResult? Function( String message)?  errorEducationType,}) {final _that = this;
switch (_that) {
case _InitialEducationType() when initialEducationType != null:
return initialEducationType();case LoadingEducationType() when loadingEducationType != null:
return loadingEducationType();case EmptyInputEducationType() when emptyInputEducationType != null:
return emptyInputEducationType();case SuccessEducationType() when successEducationType != null:
return successEducationType(_that.data);case ErrorEducationType() when errorEducationType != null:
return errorEducationType(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _InitialEducationType<T> implements EducationTypeStates<T> {
  const _InitialEducationType();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InitialEducationType<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EducationTypeStates<$T>.initialEducationType()';
}


}




/// @nodoc


class LoadingEducationType<T> implements EducationTypeStates<T> {
  const LoadingEducationType();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingEducationType<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EducationTypeStates<$T>.loadingEducationType()';
}


}




/// @nodoc


class EmptyInputEducationType<T> implements EducationTypeStates<T> {
  const EmptyInputEducationType();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptyInputEducationType<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EducationTypeStates<$T>.emptyInputEducationType()';
}


}




/// @nodoc


class SuccessEducationType<T> implements EducationTypeStates<T> {
  const SuccessEducationType(this.data);
  

 final  T data;

/// Create a copy of EducationTypeStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessEducationTypeCopyWith<T, SuccessEducationType<T>> get copyWith => _$SuccessEducationTypeCopyWithImpl<T, SuccessEducationType<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessEducationType<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'EducationTypeStates<$T>.successEducationType(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessEducationTypeCopyWith<T,$Res> implements $EducationTypeStatesCopyWith<T, $Res> {
  factory $SuccessEducationTypeCopyWith(SuccessEducationType<T> value, $Res Function(SuccessEducationType<T>) _then) = _$SuccessEducationTypeCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessEducationTypeCopyWithImpl<T,$Res>
    implements $SuccessEducationTypeCopyWith<T, $Res> {
  _$SuccessEducationTypeCopyWithImpl(this._self, this._then);

  final SuccessEducationType<T> _self;
  final $Res Function(SuccessEducationType<T>) _then;

/// Create a copy of EducationTypeStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessEducationType<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class ErrorEducationType<T> implements EducationTypeStates<T> {
  const ErrorEducationType({required this.message});
  

 final  String message;

/// Create a copy of EducationTypeStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorEducationTypeCopyWith<T, ErrorEducationType<T>> get copyWith => _$ErrorEducationTypeCopyWithImpl<T, ErrorEducationType<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorEducationType<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'EducationTypeStates<$T>.errorEducationType(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorEducationTypeCopyWith<T,$Res> implements $EducationTypeStatesCopyWith<T, $Res> {
  factory $ErrorEducationTypeCopyWith(ErrorEducationType<T> value, $Res Function(ErrorEducationType<T>) _then) = _$ErrorEducationTypeCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorEducationTypeCopyWithImpl<T,$Res>
    implements $ErrorEducationTypeCopyWith<T, $Res> {
  _$ErrorEducationTypeCopyWithImpl(this._self, this._then);

  final ErrorEducationType<T> _self;
  final $Res Function(ErrorEducationType<T>) _then;

/// Create a copy of EducationTypeStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorEducationType<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
