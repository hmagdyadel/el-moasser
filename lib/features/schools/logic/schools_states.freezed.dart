// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'schools_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SchoolsStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SchoolsStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SchoolsStates<$T>()';
}


}

/// @nodoc
class $SchoolsStatesCopyWith<T,$Res>  {
$SchoolsStatesCopyWith(SchoolsStates<T> _, $Res Function(SchoolsStates<T>) __);
}


/// Adds pattern-matching-related methods to [SchoolsStates].
extension SchoolsStatesPatterns<T> on SchoolsStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InitialSchools<T> value)?  initialSchools,TResult Function( LoadingSchoolss<T> value)?  loadingSchools,TResult Function( LoadedSchools<T> value)?  loadedSchools,TResult Function( EmptyInputSchools<T> value)?  emptyInputSchools,TResult Function( SuccessSchools<T> value)?  successSchools,TResult Function( ErrorSchools<T> value)?  errorSchools,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InitialSchools() when initialSchools != null:
return initialSchools(_that);case LoadingSchoolss() when loadingSchools != null:
return loadingSchools(_that);case LoadedSchools() when loadedSchools != null:
return loadedSchools(_that);case EmptyInputSchools() when emptyInputSchools != null:
return emptyInputSchools(_that);case SuccessSchools() when successSchools != null:
return successSchools(_that);case ErrorSchools() when errorSchools != null:
return errorSchools(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InitialSchools<T> value)  initialSchools,required TResult Function( LoadingSchoolss<T> value)  loadingSchools,required TResult Function( LoadedSchools<T> value)  loadedSchools,required TResult Function( EmptyInputSchools<T> value)  emptyInputSchools,required TResult Function( SuccessSchools<T> value)  successSchools,required TResult Function( ErrorSchools<T> value)  errorSchools,}){
final _that = this;
switch (_that) {
case InitialSchools():
return initialSchools(_that);case LoadingSchoolss():
return loadingSchools(_that);case LoadedSchools():
return loadedSchools(_that);case EmptyInputSchools():
return emptyInputSchools(_that);case SuccessSchools():
return successSchools(_that);case ErrorSchools():
return errorSchools(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InitialSchools<T> value)?  initialSchools,TResult? Function( LoadingSchoolss<T> value)?  loadingSchools,TResult? Function( LoadedSchools<T> value)?  loadedSchools,TResult? Function( EmptyInputSchools<T> value)?  emptyInputSchools,TResult? Function( SuccessSchools<T> value)?  successSchools,TResult? Function( ErrorSchools<T> value)?  errorSchools,}){
final _that = this;
switch (_that) {
case InitialSchools() when initialSchools != null:
return initialSchools(_that);case LoadingSchoolss() when loadingSchools != null:
return loadingSchools(_that);case LoadedSchools() when loadedSchools != null:
return loadedSchools(_that);case EmptyInputSchools() when emptyInputSchools != null:
return emptyInputSchools(_that);case SuccessSchools() when successSchools != null:
return successSchools(_that);case ErrorSchools() when errorSchools != null:
return errorSchools(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initialSchools,TResult Function()?  loadingSchools,TResult Function()?  loadedSchools,TResult Function()?  emptyInputSchools,TResult Function( T data)?  successSchools,TResult Function( String message)?  errorSchools,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InitialSchools() when initialSchools != null:
return initialSchools();case LoadingSchoolss() when loadingSchools != null:
return loadingSchools();case LoadedSchools() when loadedSchools != null:
return loadedSchools();case EmptyInputSchools() when emptyInputSchools != null:
return emptyInputSchools();case SuccessSchools() when successSchools != null:
return successSchools(_that.data);case ErrorSchools() when errorSchools != null:
return errorSchools(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initialSchools,required TResult Function()  loadingSchools,required TResult Function()  loadedSchools,required TResult Function()  emptyInputSchools,required TResult Function( T data)  successSchools,required TResult Function( String message)  errorSchools,}) {final _that = this;
switch (_that) {
case InitialSchools():
return initialSchools();case LoadingSchoolss():
return loadingSchools();case LoadedSchools():
return loadedSchools();case EmptyInputSchools():
return emptyInputSchools();case SuccessSchools():
return successSchools(_that.data);case ErrorSchools():
return errorSchools(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initialSchools,TResult? Function()?  loadingSchools,TResult? Function()?  loadedSchools,TResult? Function()?  emptyInputSchools,TResult? Function( T data)?  successSchools,TResult? Function( String message)?  errorSchools,}) {final _that = this;
switch (_that) {
case InitialSchools() when initialSchools != null:
return initialSchools();case LoadingSchoolss() when loadingSchools != null:
return loadingSchools();case LoadedSchools() when loadedSchools != null:
return loadedSchools();case EmptyInputSchools() when emptyInputSchools != null:
return emptyInputSchools();case SuccessSchools() when successSchools != null:
return successSchools(_that.data);case ErrorSchools() when errorSchools != null:
return errorSchools(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class InitialSchools<T> implements SchoolsStates<T> {
  const InitialSchools();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InitialSchools<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SchoolsStates<$T>.initialSchools()';
}


}




/// @nodoc


class LoadingSchoolss<T> implements SchoolsStates<T> {
  const LoadingSchoolss();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingSchoolss<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SchoolsStates<$T>.loadingSchools()';
}


}




/// @nodoc


class LoadedSchools<T> implements SchoolsStates<T> {
  const LoadedSchools();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadedSchools<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SchoolsStates<$T>.loadedSchools()';
}


}




/// @nodoc


class EmptyInputSchools<T> implements SchoolsStates<T> {
  const EmptyInputSchools();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptyInputSchools<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SchoolsStates<$T>.emptyInputSchools()';
}


}




/// @nodoc


class SuccessSchools<T> implements SchoolsStates<T> {
  const SuccessSchools(this.data);
  

 final  T data;

/// Create a copy of SchoolsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessSchoolsCopyWith<T, SuccessSchools<T>> get copyWith => _$SuccessSchoolsCopyWithImpl<T, SuccessSchools<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessSchools<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'SchoolsStates<$T>.successSchools(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessSchoolsCopyWith<T,$Res> implements $SchoolsStatesCopyWith<T, $Res> {
  factory $SuccessSchoolsCopyWith(SuccessSchools<T> value, $Res Function(SuccessSchools<T>) _then) = _$SuccessSchoolsCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessSchoolsCopyWithImpl<T,$Res>
    implements $SuccessSchoolsCopyWith<T, $Res> {
  _$SuccessSchoolsCopyWithImpl(this._self, this._then);

  final SuccessSchools<T> _self;
  final $Res Function(SuccessSchools<T>) _then;

/// Create a copy of SchoolsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessSchools<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class ErrorSchools<T> implements SchoolsStates<T> {
  const ErrorSchools({required this.message});
  

 final  String message;

/// Create a copy of SchoolsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorSchoolsCopyWith<T, ErrorSchools<T>> get copyWith => _$ErrorSchoolsCopyWithImpl<T, ErrorSchools<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorSchools<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'SchoolsStates<$T>.errorSchools(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorSchoolsCopyWith<T,$Res> implements $SchoolsStatesCopyWith<T, $Res> {
  factory $ErrorSchoolsCopyWith(ErrorSchools<T> value, $Res Function(ErrorSchools<T>) _then) = _$ErrorSchoolsCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorSchoolsCopyWithImpl<T,$Res>
    implements $ErrorSchoolsCopyWith<T, $Res> {
  _$ErrorSchoolsCopyWithImpl(this._self, this._then);

  final ErrorSchools<T> _self;
  final $Res Function(ErrorSchools<T>) _then;

/// Create a copy of SchoolsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorSchools<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
