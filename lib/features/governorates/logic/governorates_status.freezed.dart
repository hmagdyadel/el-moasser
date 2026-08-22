// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'governorates_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GovernoratesStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GovernoratesStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GovernoratesStates<$T>()';
}


}

/// @nodoc
class $GovernoratesStatesCopyWith<T,$Res>  {
$GovernoratesStatesCopyWith(GovernoratesStates<T> _, $Res Function(GovernoratesStates<T>) __);
}


/// Adds pattern-matching-related methods to [GovernoratesStates].
extension GovernoratesStatesPatterns<T> on GovernoratesStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InitialGovernorates<T> value)?  initialGovernorates,TResult Function( LoadingGovernorates<T> value)?  loadingGovernorates,TResult Function( LoadedGovernorates<T> value)?  loadedGovernorates,TResult Function( EmptyInputGovernorates<T> value)?  emptyInputGovernorates,TResult Function( SuccessGovernorates<T> value)?  successGovernorates,TResult Function( ErrorGovernorates<T> value)?  errorGovernorates,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InitialGovernorates() when initialGovernorates != null:
return initialGovernorates(_that);case LoadingGovernorates() when loadingGovernorates != null:
return loadingGovernorates(_that);case LoadedGovernorates() when loadedGovernorates != null:
return loadedGovernorates(_that);case EmptyInputGovernorates() when emptyInputGovernorates != null:
return emptyInputGovernorates(_that);case SuccessGovernorates() when successGovernorates != null:
return successGovernorates(_that);case ErrorGovernorates() when errorGovernorates != null:
return errorGovernorates(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InitialGovernorates<T> value)  initialGovernorates,required TResult Function( LoadingGovernorates<T> value)  loadingGovernorates,required TResult Function( LoadedGovernorates<T> value)  loadedGovernorates,required TResult Function( EmptyInputGovernorates<T> value)  emptyInputGovernorates,required TResult Function( SuccessGovernorates<T> value)  successGovernorates,required TResult Function( ErrorGovernorates<T> value)  errorGovernorates,}){
final _that = this;
switch (_that) {
case InitialGovernorates():
return initialGovernorates(_that);case LoadingGovernorates():
return loadingGovernorates(_that);case LoadedGovernorates():
return loadedGovernorates(_that);case EmptyInputGovernorates():
return emptyInputGovernorates(_that);case SuccessGovernorates():
return successGovernorates(_that);case ErrorGovernorates():
return errorGovernorates(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InitialGovernorates<T> value)?  initialGovernorates,TResult? Function( LoadingGovernorates<T> value)?  loadingGovernorates,TResult? Function( LoadedGovernorates<T> value)?  loadedGovernorates,TResult? Function( EmptyInputGovernorates<T> value)?  emptyInputGovernorates,TResult? Function( SuccessGovernorates<T> value)?  successGovernorates,TResult? Function( ErrorGovernorates<T> value)?  errorGovernorates,}){
final _that = this;
switch (_that) {
case InitialGovernorates() when initialGovernorates != null:
return initialGovernorates(_that);case LoadingGovernorates() when loadingGovernorates != null:
return loadingGovernorates(_that);case LoadedGovernorates() when loadedGovernorates != null:
return loadedGovernorates(_that);case EmptyInputGovernorates() when emptyInputGovernorates != null:
return emptyInputGovernorates(_that);case SuccessGovernorates() when successGovernorates != null:
return successGovernorates(_that);case ErrorGovernorates() when errorGovernorates != null:
return errorGovernorates(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initialGovernorates,TResult Function()?  loadingGovernorates,TResult Function()?  loadedGovernorates,TResult Function()?  emptyInputGovernorates,TResult Function( T data)?  successGovernorates,TResult Function( String message)?  errorGovernorates,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InitialGovernorates() when initialGovernorates != null:
return initialGovernorates();case LoadingGovernorates() when loadingGovernorates != null:
return loadingGovernorates();case LoadedGovernorates() when loadedGovernorates != null:
return loadedGovernorates();case EmptyInputGovernorates() when emptyInputGovernorates != null:
return emptyInputGovernorates();case SuccessGovernorates() when successGovernorates != null:
return successGovernorates(_that.data);case ErrorGovernorates() when errorGovernorates != null:
return errorGovernorates(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initialGovernorates,required TResult Function()  loadingGovernorates,required TResult Function()  loadedGovernorates,required TResult Function()  emptyInputGovernorates,required TResult Function( T data)  successGovernorates,required TResult Function( String message)  errorGovernorates,}) {final _that = this;
switch (_that) {
case InitialGovernorates():
return initialGovernorates();case LoadingGovernorates():
return loadingGovernorates();case LoadedGovernorates():
return loadedGovernorates();case EmptyInputGovernorates():
return emptyInputGovernorates();case SuccessGovernorates():
return successGovernorates(_that.data);case ErrorGovernorates():
return errorGovernorates(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initialGovernorates,TResult? Function()?  loadingGovernorates,TResult? Function()?  loadedGovernorates,TResult? Function()?  emptyInputGovernorates,TResult? Function( T data)?  successGovernorates,TResult? Function( String message)?  errorGovernorates,}) {final _that = this;
switch (_that) {
case InitialGovernorates() when initialGovernorates != null:
return initialGovernorates();case LoadingGovernorates() when loadingGovernorates != null:
return loadingGovernorates();case LoadedGovernorates() when loadedGovernorates != null:
return loadedGovernorates();case EmptyInputGovernorates() when emptyInputGovernorates != null:
return emptyInputGovernorates();case SuccessGovernorates() when successGovernorates != null:
return successGovernorates(_that.data);case ErrorGovernorates() when errorGovernorates != null:
return errorGovernorates(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class InitialGovernorates<T> implements GovernoratesStates<T> {
  const InitialGovernorates();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InitialGovernorates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GovernoratesStates<$T>.initialGovernorates()';
}


}




/// @nodoc


class LoadingGovernorates<T> implements GovernoratesStates<T> {
  const LoadingGovernorates();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingGovernorates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GovernoratesStates<$T>.loadingGovernorates()';
}


}




/// @nodoc


class LoadedGovernorates<T> implements GovernoratesStates<T> {
  const LoadedGovernorates();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadedGovernorates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GovernoratesStates<$T>.loadedGovernorates()';
}


}




/// @nodoc


class EmptyInputGovernorates<T> implements GovernoratesStates<T> {
  const EmptyInputGovernorates();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptyInputGovernorates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GovernoratesStates<$T>.emptyInputGovernorates()';
}


}




/// @nodoc


class SuccessGovernorates<T> implements GovernoratesStates<T> {
  const SuccessGovernorates(this.data);
  

 final  T data;

/// Create a copy of GovernoratesStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessGovernoratesCopyWith<T, SuccessGovernorates<T>> get copyWith => _$SuccessGovernoratesCopyWithImpl<T, SuccessGovernorates<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessGovernorates<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'GovernoratesStates<$T>.successGovernorates(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessGovernoratesCopyWith<T,$Res> implements $GovernoratesStatesCopyWith<T, $Res> {
  factory $SuccessGovernoratesCopyWith(SuccessGovernorates<T> value, $Res Function(SuccessGovernorates<T>) _then) = _$SuccessGovernoratesCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessGovernoratesCopyWithImpl<T,$Res>
    implements $SuccessGovernoratesCopyWith<T, $Res> {
  _$SuccessGovernoratesCopyWithImpl(this._self, this._then);

  final SuccessGovernorates<T> _self;
  final $Res Function(SuccessGovernorates<T>) _then;

/// Create a copy of GovernoratesStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessGovernorates<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class ErrorGovernorates<T> implements GovernoratesStates<T> {
  const ErrorGovernorates({required this.message});
  

 final  String message;

/// Create a copy of GovernoratesStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorGovernoratesCopyWith<T, ErrorGovernorates<T>> get copyWith => _$ErrorGovernoratesCopyWithImpl<T, ErrorGovernorates<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorGovernorates<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'GovernoratesStates<$T>.errorGovernorates(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorGovernoratesCopyWith<T,$Res> implements $GovernoratesStatesCopyWith<T, $Res> {
  factory $ErrorGovernoratesCopyWith(ErrorGovernorates<T> value, $Res Function(ErrorGovernorates<T>) _then) = _$ErrorGovernoratesCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorGovernoratesCopyWithImpl<T,$Res>
    implements $ErrorGovernoratesCopyWith<T, $Res> {
  _$ErrorGovernoratesCopyWithImpl(this._self, this._then);

  final ErrorGovernorates<T> _self;
  final $Res Function(ErrorGovernorates<T>) _then;

/// Create a copy of GovernoratesStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorGovernorates<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
