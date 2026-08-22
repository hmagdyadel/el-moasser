// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'divisions_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DivisionsStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DivisionsStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DivisionsStates<$T>()';
}


}

/// @nodoc
class $DivisionsStatesCopyWith<T,$Res>  {
$DivisionsStatesCopyWith(DivisionsStates<T> _, $Res Function(DivisionsStates<T>) __);
}


/// Adds pattern-matching-related methods to [DivisionsStates].
extension DivisionsStatesPatterns<T> on DivisionsStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InitialDivisions<T> value)?  initialDivisions,TResult Function( LoadingDivisions<T> value)?  loadingDivisions,TResult Function( LoadedDivisions<T> value)?  loadedDivisions,TResult Function( EmptyInputDivisions<T> value)?  emptyInputDivisions,TResult Function( SuccessDivisions<T> value)?  successDivisions,TResult Function( ErrorDivisions<T> value)?  errorDivisions,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InitialDivisions() when initialDivisions != null:
return initialDivisions(_that);case LoadingDivisions() when loadingDivisions != null:
return loadingDivisions(_that);case LoadedDivisions() when loadedDivisions != null:
return loadedDivisions(_that);case EmptyInputDivisions() when emptyInputDivisions != null:
return emptyInputDivisions(_that);case SuccessDivisions() when successDivisions != null:
return successDivisions(_that);case ErrorDivisions() when errorDivisions != null:
return errorDivisions(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InitialDivisions<T> value)  initialDivisions,required TResult Function( LoadingDivisions<T> value)  loadingDivisions,required TResult Function( LoadedDivisions<T> value)  loadedDivisions,required TResult Function( EmptyInputDivisions<T> value)  emptyInputDivisions,required TResult Function( SuccessDivisions<T> value)  successDivisions,required TResult Function( ErrorDivisions<T> value)  errorDivisions,}){
final _that = this;
switch (_that) {
case InitialDivisions():
return initialDivisions(_that);case LoadingDivisions():
return loadingDivisions(_that);case LoadedDivisions():
return loadedDivisions(_that);case EmptyInputDivisions():
return emptyInputDivisions(_that);case SuccessDivisions():
return successDivisions(_that);case ErrorDivisions():
return errorDivisions(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InitialDivisions<T> value)?  initialDivisions,TResult? Function( LoadingDivisions<T> value)?  loadingDivisions,TResult? Function( LoadedDivisions<T> value)?  loadedDivisions,TResult? Function( EmptyInputDivisions<T> value)?  emptyInputDivisions,TResult? Function( SuccessDivisions<T> value)?  successDivisions,TResult? Function( ErrorDivisions<T> value)?  errorDivisions,}){
final _that = this;
switch (_that) {
case InitialDivisions() when initialDivisions != null:
return initialDivisions(_that);case LoadingDivisions() when loadingDivisions != null:
return loadingDivisions(_that);case LoadedDivisions() when loadedDivisions != null:
return loadedDivisions(_that);case EmptyInputDivisions() when emptyInputDivisions != null:
return emptyInputDivisions(_that);case SuccessDivisions() when successDivisions != null:
return successDivisions(_that);case ErrorDivisions() when errorDivisions != null:
return errorDivisions(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initialDivisions,TResult Function()?  loadingDivisions,TResult Function()?  loadedDivisions,TResult Function()?  emptyInputDivisions,TResult Function( T data)?  successDivisions,TResult Function( String message)?  errorDivisions,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InitialDivisions() when initialDivisions != null:
return initialDivisions();case LoadingDivisions() when loadingDivisions != null:
return loadingDivisions();case LoadedDivisions() when loadedDivisions != null:
return loadedDivisions();case EmptyInputDivisions() when emptyInputDivisions != null:
return emptyInputDivisions();case SuccessDivisions() when successDivisions != null:
return successDivisions(_that.data);case ErrorDivisions() when errorDivisions != null:
return errorDivisions(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initialDivisions,required TResult Function()  loadingDivisions,required TResult Function()  loadedDivisions,required TResult Function()  emptyInputDivisions,required TResult Function( T data)  successDivisions,required TResult Function( String message)  errorDivisions,}) {final _that = this;
switch (_that) {
case InitialDivisions():
return initialDivisions();case LoadingDivisions():
return loadingDivisions();case LoadedDivisions():
return loadedDivisions();case EmptyInputDivisions():
return emptyInputDivisions();case SuccessDivisions():
return successDivisions(_that.data);case ErrorDivisions():
return errorDivisions(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initialDivisions,TResult? Function()?  loadingDivisions,TResult? Function()?  loadedDivisions,TResult? Function()?  emptyInputDivisions,TResult? Function( T data)?  successDivisions,TResult? Function( String message)?  errorDivisions,}) {final _that = this;
switch (_that) {
case InitialDivisions() when initialDivisions != null:
return initialDivisions();case LoadingDivisions() when loadingDivisions != null:
return loadingDivisions();case LoadedDivisions() when loadedDivisions != null:
return loadedDivisions();case EmptyInputDivisions() when emptyInputDivisions != null:
return emptyInputDivisions();case SuccessDivisions() when successDivisions != null:
return successDivisions(_that.data);case ErrorDivisions() when errorDivisions != null:
return errorDivisions(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class InitialDivisions<T> implements DivisionsStates<T> {
  const InitialDivisions();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InitialDivisions<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DivisionsStates<$T>.initialDivisions()';
}


}




/// @nodoc


class LoadingDivisions<T> implements DivisionsStates<T> {
  const LoadingDivisions();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingDivisions<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DivisionsStates<$T>.loadingDivisions()';
}


}




/// @nodoc


class LoadedDivisions<T> implements DivisionsStates<T> {
  const LoadedDivisions();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadedDivisions<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DivisionsStates<$T>.loadedDivisions()';
}


}




/// @nodoc


class EmptyInputDivisions<T> implements DivisionsStates<T> {
  const EmptyInputDivisions();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptyInputDivisions<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DivisionsStates<$T>.emptyInputDivisions()';
}


}




/// @nodoc


class SuccessDivisions<T> implements DivisionsStates<T> {
  const SuccessDivisions(this.data);
  

 final  T data;

/// Create a copy of DivisionsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessDivisionsCopyWith<T, SuccessDivisions<T>> get copyWith => _$SuccessDivisionsCopyWithImpl<T, SuccessDivisions<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessDivisions<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'DivisionsStates<$T>.successDivisions(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessDivisionsCopyWith<T,$Res> implements $DivisionsStatesCopyWith<T, $Res> {
  factory $SuccessDivisionsCopyWith(SuccessDivisions<T> value, $Res Function(SuccessDivisions<T>) _then) = _$SuccessDivisionsCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessDivisionsCopyWithImpl<T,$Res>
    implements $SuccessDivisionsCopyWith<T, $Res> {
  _$SuccessDivisionsCopyWithImpl(this._self, this._then);

  final SuccessDivisions<T> _self;
  final $Res Function(SuccessDivisions<T>) _then;

/// Create a copy of DivisionsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessDivisions<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class ErrorDivisions<T> implements DivisionsStates<T> {
  const ErrorDivisions({required this.message});
  

 final  String message;

/// Create a copy of DivisionsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorDivisionsCopyWith<T, ErrorDivisions<T>> get copyWith => _$ErrorDivisionsCopyWithImpl<T, ErrorDivisions<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorDivisions<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'DivisionsStates<$T>.errorDivisions(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorDivisionsCopyWith<T,$Res> implements $DivisionsStatesCopyWith<T, $Res> {
  factory $ErrorDivisionsCopyWith(ErrorDivisions<T> value, $Res Function(ErrorDivisions<T>) _then) = _$ErrorDivisionsCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorDivisionsCopyWithImpl<T,$Res>
    implements $ErrorDivisionsCopyWith<T, $Res> {
  _$ErrorDivisionsCopyWithImpl(this._self, this._then);

  final ErrorDivisions<T> _self;
  final $Res Function(ErrorDivisions<T>) _then;

/// Create a copy of DivisionsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorDivisions<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
