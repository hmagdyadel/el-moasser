// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'directorates_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DirectoratesStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DirectoratesStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DirectoratesStates<$T>()';
}


}

/// @nodoc
class $DirectoratesStatesCopyWith<T,$Res>  {
$DirectoratesStatesCopyWith(DirectoratesStates<T> _, $Res Function(DirectoratesStates<T>) __);
}


/// Adds pattern-matching-related methods to [DirectoratesStates].
extension DirectoratesStatesPatterns<T> on DirectoratesStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InitialDirectorates<T> value)?  initialDirectorates,TResult Function( LoadingDirectorates<T> value)?  loadingDirectorates,TResult Function( LoadedDirectorates<T> value)?  loadedDirectorates,TResult Function( EmptyInputDirectorates<T> value)?  emptyInputDirectorates,TResult Function( SuccessDirectorates<T> value)?  successDirectorates,TResult Function( ErrorDirectorates<T> value)?  errorDirectorates,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InitialDirectorates() when initialDirectorates != null:
return initialDirectorates(_that);case LoadingDirectorates() when loadingDirectorates != null:
return loadingDirectorates(_that);case LoadedDirectorates() when loadedDirectorates != null:
return loadedDirectorates(_that);case EmptyInputDirectorates() when emptyInputDirectorates != null:
return emptyInputDirectorates(_that);case SuccessDirectorates() when successDirectorates != null:
return successDirectorates(_that);case ErrorDirectorates() when errorDirectorates != null:
return errorDirectorates(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InitialDirectorates<T> value)  initialDirectorates,required TResult Function( LoadingDirectorates<T> value)  loadingDirectorates,required TResult Function( LoadedDirectorates<T> value)  loadedDirectorates,required TResult Function( EmptyInputDirectorates<T> value)  emptyInputDirectorates,required TResult Function( SuccessDirectorates<T> value)  successDirectorates,required TResult Function( ErrorDirectorates<T> value)  errorDirectorates,}){
final _that = this;
switch (_that) {
case InitialDirectorates():
return initialDirectorates(_that);case LoadingDirectorates():
return loadingDirectorates(_that);case LoadedDirectorates():
return loadedDirectorates(_that);case EmptyInputDirectorates():
return emptyInputDirectorates(_that);case SuccessDirectorates():
return successDirectorates(_that);case ErrorDirectorates():
return errorDirectorates(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InitialDirectorates<T> value)?  initialDirectorates,TResult? Function( LoadingDirectorates<T> value)?  loadingDirectorates,TResult? Function( LoadedDirectorates<T> value)?  loadedDirectorates,TResult? Function( EmptyInputDirectorates<T> value)?  emptyInputDirectorates,TResult? Function( SuccessDirectorates<T> value)?  successDirectorates,TResult? Function( ErrorDirectorates<T> value)?  errorDirectorates,}){
final _that = this;
switch (_that) {
case InitialDirectorates() when initialDirectorates != null:
return initialDirectorates(_that);case LoadingDirectorates() when loadingDirectorates != null:
return loadingDirectorates(_that);case LoadedDirectorates() when loadedDirectorates != null:
return loadedDirectorates(_that);case EmptyInputDirectorates() when emptyInputDirectorates != null:
return emptyInputDirectorates(_that);case SuccessDirectorates() when successDirectorates != null:
return successDirectorates(_that);case ErrorDirectorates() when errorDirectorates != null:
return errorDirectorates(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initialDirectorates,TResult Function()?  loadingDirectorates,TResult Function()?  loadedDirectorates,TResult Function()?  emptyInputDirectorates,TResult Function( T data)?  successDirectorates,TResult Function( String message)?  errorDirectorates,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InitialDirectorates() when initialDirectorates != null:
return initialDirectorates();case LoadingDirectorates() when loadingDirectorates != null:
return loadingDirectorates();case LoadedDirectorates() when loadedDirectorates != null:
return loadedDirectorates();case EmptyInputDirectorates() when emptyInputDirectorates != null:
return emptyInputDirectorates();case SuccessDirectorates() when successDirectorates != null:
return successDirectorates(_that.data);case ErrorDirectorates() when errorDirectorates != null:
return errorDirectorates(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initialDirectorates,required TResult Function()  loadingDirectorates,required TResult Function()  loadedDirectorates,required TResult Function()  emptyInputDirectorates,required TResult Function( T data)  successDirectorates,required TResult Function( String message)  errorDirectorates,}) {final _that = this;
switch (_that) {
case InitialDirectorates():
return initialDirectorates();case LoadingDirectorates():
return loadingDirectorates();case LoadedDirectorates():
return loadedDirectorates();case EmptyInputDirectorates():
return emptyInputDirectorates();case SuccessDirectorates():
return successDirectorates(_that.data);case ErrorDirectorates():
return errorDirectorates(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initialDirectorates,TResult? Function()?  loadingDirectorates,TResult? Function()?  loadedDirectorates,TResult? Function()?  emptyInputDirectorates,TResult? Function( T data)?  successDirectorates,TResult? Function( String message)?  errorDirectorates,}) {final _that = this;
switch (_that) {
case InitialDirectorates() when initialDirectorates != null:
return initialDirectorates();case LoadingDirectorates() when loadingDirectorates != null:
return loadingDirectorates();case LoadedDirectorates() when loadedDirectorates != null:
return loadedDirectorates();case EmptyInputDirectorates() when emptyInputDirectorates != null:
return emptyInputDirectorates();case SuccessDirectorates() when successDirectorates != null:
return successDirectorates(_that.data);case ErrorDirectorates() when errorDirectorates != null:
return errorDirectorates(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class InitialDirectorates<T> implements DirectoratesStates<T> {
  const InitialDirectorates();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InitialDirectorates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DirectoratesStates<$T>.initialDirectorates()';
}


}




/// @nodoc


class LoadingDirectorates<T> implements DirectoratesStates<T> {
  const LoadingDirectorates();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingDirectorates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DirectoratesStates<$T>.loadingDirectorates()';
}


}




/// @nodoc


class LoadedDirectorates<T> implements DirectoratesStates<T> {
  const LoadedDirectorates();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadedDirectorates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DirectoratesStates<$T>.loadedDirectorates()';
}


}




/// @nodoc


class EmptyInputDirectorates<T> implements DirectoratesStates<T> {
  const EmptyInputDirectorates();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptyInputDirectorates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DirectoratesStates<$T>.emptyInputDirectorates()';
}


}




/// @nodoc


class SuccessDirectorates<T> implements DirectoratesStates<T> {
  const SuccessDirectorates(this.data);
  

 final  T data;

/// Create a copy of DirectoratesStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessDirectoratesCopyWith<T, SuccessDirectorates<T>> get copyWith => _$SuccessDirectoratesCopyWithImpl<T, SuccessDirectorates<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessDirectorates<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'DirectoratesStates<$T>.successDirectorates(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessDirectoratesCopyWith<T,$Res> implements $DirectoratesStatesCopyWith<T, $Res> {
  factory $SuccessDirectoratesCopyWith(SuccessDirectorates<T> value, $Res Function(SuccessDirectorates<T>) _then) = _$SuccessDirectoratesCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessDirectoratesCopyWithImpl<T,$Res>
    implements $SuccessDirectoratesCopyWith<T, $Res> {
  _$SuccessDirectoratesCopyWithImpl(this._self, this._then);

  final SuccessDirectorates<T> _self;
  final $Res Function(SuccessDirectorates<T>) _then;

/// Create a copy of DirectoratesStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessDirectorates<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class ErrorDirectorates<T> implements DirectoratesStates<T> {
  const ErrorDirectorates({required this.message});
  

 final  String message;

/// Create a copy of DirectoratesStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorDirectoratesCopyWith<T, ErrorDirectorates<T>> get copyWith => _$ErrorDirectoratesCopyWithImpl<T, ErrorDirectorates<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorDirectorates<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'DirectoratesStates<$T>.errorDirectorates(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorDirectoratesCopyWith<T,$Res> implements $DirectoratesStatesCopyWith<T, $Res> {
  factory $ErrorDirectoratesCopyWith(ErrorDirectorates<T> value, $Res Function(ErrorDirectorates<T>) _then) = _$ErrorDirectoratesCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorDirectoratesCopyWithImpl<T,$Res>
    implements $ErrorDirectoratesCopyWith<T, $Res> {
  _$ErrorDirectoratesCopyWithImpl(this._self, this._then);

  final ErrorDirectorates<T> _self;
  final $Res Function(ErrorDirectorates<T>) _then;

/// Create a copy of DirectoratesStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorDirectorates<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
