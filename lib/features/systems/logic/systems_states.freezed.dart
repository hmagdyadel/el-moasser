// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'systems_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SystemsStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SystemsStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SystemsStates<$T>()';
}


}

/// @nodoc
class $SystemsStatesCopyWith<T,$Res>  {
$SystemsStatesCopyWith(SystemsStates<T> _, $Res Function(SystemsStates<T>) __);
}


/// Adds pattern-matching-related methods to [SystemsStates].
extension SystemsStatesPatterns<T> on SystemsStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InitialSystems<T> value)?  initialSystems,TResult Function( LoadingSystems<T> value)?  loadingSystems,TResult Function( LoadedSystems<T> value)?  loadedSystems,TResult Function( EmptyInputSystems<T> value)?  emptyInputSystems,TResult Function( SuccessSystems<T> value)?  successSystems,TResult Function( ErrorSystems<T> value)?  errorSystems,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InitialSystems() when initialSystems != null:
return initialSystems(_that);case LoadingSystems() when loadingSystems != null:
return loadingSystems(_that);case LoadedSystems() when loadedSystems != null:
return loadedSystems(_that);case EmptyInputSystems() when emptyInputSystems != null:
return emptyInputSystems(_that);case SuccessSystems() when successSystems != null:
return successSystems(_that);case ErrorSystems() when errorSystems != null:
return errorSystems(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InitialSystems<T> value)  initialSystems,required TResult Function( LoadingSystems<T> value)  loadingSystems,required TResult Function( LoadedSystems<T> value)  loadedSystems,required TResult Function( EmptyInputSystems<T> value)  emptyInputSystems,required TResult Function( SuccessSystems<T> value)  successSystems,required TResult Function( ErrorSystems<T> value)  errorSystems,}){
final _that = this;
switch (_that) {
case InitialSystems():
return initialSystems(_that);case LoadingSystems():
return loadingSystems(_that);case LoadedSystems():
return loadedSystems(_that);case EmptyInputSystems():
return emptyInputSystems(_that);case SuccessSystems():
return successSystems(_that);case ErrorSystems():
return errorSystems(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InitialSystems<T> value)?  initialSystems,TResult? Function( LoadingSystems<T> value)?  loadingSystems,TResult? Function( LoadedSystems<T> value)?  loadedSystems,TResult? Function( EmptyInputSystems<T> value)?  emptyInputSystems,TResult? Function( SuccessSystems<T> value)?  successSystems,TResult? Function( ErrorSystems<T> value)?  errorSystems,}){
final _that = this;
switch (_that) {
case InitialSystems() when initialSystems != null:
return initialSystems(_that);case LoadingSystems() when loadingSystems != null:
return loadingSystems(_that);case LoadedSystems() when loadedSystems != null:
return loadedSystems(_that);case EmptyInputSystems() when emptyInputSystems != null:
return emptyInputSystems(_that);case SuccessSystems() when successSystems != null:
return successSystems(_that);case ErrorSystems() when errorSystems != null:
return errorSystems(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initialSystems,TResult Function()?  loadingSystems,TResult Function()?  loadedSystems,TResult Function()?  emptyInputSystems,TResult Function( T data)?  successSystems,TResult Function( String message)?  errorSystems,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InitialSystems() when initialSystems != null:
return initialSystems();case LoadingSystems() when loadingSystems != null:
return loadingSystems();case LoadedSystems() when loadedSystems != null:
return loadedSystems();case EmptyInputSystems() when emptyInputSystems != null:
return emptyInputSystems();case SuccessSystems() when successSystems != null:
return successSystems(_that.data);case ErrorSystems() when errorSystems != null:
return errorSystems(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initialSystems,required TResult Function()  loadingSystems,required TResult Function()  loadedSystems,required TResult Function()  emptyInputSystems,required TResult Function( T data)  successSystems,required TResult Function( String message)  errorSystems,}) {final _that = this;
switch (_that) {
case InitialSystems():
return initialSystems();case LoadingSystems():
return loadingSystems();case LoadedSystems():
return loadedSystems();case EmptyInputSystems():
return emptyInputSystems();case SuccessSystems():
return successSystems(_that.data);case ErrorSystems():
return errorSystems(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initialSystems,TResult? Function()?  loadingSystems,TResult? Function()?  loadedSystems,TResult? Function()?  emptyInputSystems,TResult? Function( T data)?  successSystems,TResult? Function( String message)?  errorSystems,}) {final _that = this;
switch (_that) {
case InitialSystems() when initialSystems != null:
return initialSystems();case LoadingSystems() when loadingSystems != null:
return loadingSystems();case LoadedSystems() when loadedSystems != null:
return loadedSystems();case EmptyInputSystems() when emptyInputSystems != null:
return emptyInputSystems();case SuccessSystems() when successSystems != null:
return successSystems(_that.data);case ErrorSystems() when errorSystems != null:
return errorSystems(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class InitialSystems<T> implements SystemsStates<T> {
  const InitialSystems();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InitialSystems<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SystemsStates<$T>.initialSystems()';
}


}




/// @nodoc


class LoadingSystems<T> implements SystemsStates<T> {
  const LoadingSystems();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingSystems<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SystemsStates<$T>.loadingSystems()';
}


}




/// @nodoc


class LoadedSystems<T> implements SystemsStates<T> {
  const LoadedSystems();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadedSystems<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SystemsStates<$T>.loadedSystems()';
}


}




/// @nodoc


class EmptyInputSystems<T> implements SystemsStates<T> {
  const EmptyInputSystems();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptyInputSystems<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SystemsStates<$T>.emptyInputSystems()';
}


}




/// @nodoc


class SuccessSystems<T> implements SystemsStates<T> {
  const SuccessSystems(this.data);
  

 final  T data;

/// Create a copy of SystemsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessSystemsCopyWith<T, SuccessSystems<T>> get copyWith => _$SuccessSystemsCopyWithImpl<T, SuccessSystems<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessSystems<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'SystemsStates<$T>.successSystems(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessSystemsCopyWith<T,$Res> implements $SystemsStatesCopyWith<T, $Res> {
  factory $SuccessSystemsCopyWith(SuccessSystems<T> value, $Res Function(SuccessSystems<T>) _then) = _$SuccessSystemsCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessSystemsCopyWithImpl<T,$Res>
    implements $SuccessSystemsCopyWith<T, $Res> {
  _$SuccessSystemsCopyWithImpl(this._self, this._then);

  final SuccessSystems<T> _self;
  final $Res Function(SuccessSystems<T>) _then;

/// Create a copy of SystemsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessSystems<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class ErrorSystems<T> implements SystemsStates<T> {
  const ErrorSystems({required this.message});
  

 final  String message;

/// Create a copy of SystemsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorSystemsCopyWith<T, ErrorSystems<T>> get copyWith => _$ErrorSystemsCopyWithImpl<T, ErrorSystems<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorSystems<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'SystemsStates<$T>.errorSystems(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorSystemsCopyWith<T,$Res> implements $SystemsStatesCopyWith<T, $Res> {
  factory $ErrorSystemsCopyWith(ErrorSystems<T> value, $Res Function(ErrorSystems<T>) _then) = _$ErrorSystemsCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorSystemsCopyWithImpl<T,$Res>
    implements $ErrorSystemsCopyWith<T, $Res> {
  _$ErrorSystemsCopyWithImpl(this._self, this._then);

  final ErrorSystems<T> _self;
  final $Res Function(ErrorSystems<T>) _then;

/// Create a copy of SystemsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorSystems<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
