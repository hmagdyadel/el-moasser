// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_question_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddQuestionState<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddQuestionState<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddQuestionState<$T>()';
}


}

/// @nodoc
class $AddQuestionStateCopyWith<T,$Res>  {
$AddQuestionStateCopyWith(AddQuestionState<T> _, $Res Function(AddQuestionState<T>) __);
}


/// Adds pattern-matching-related methods to [AddQuestionState].
extension AddQuestionStatePatterns<T> on AddQuestionState<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InitialAddQuestionState<T> value)?  initial,TResult Function( LoadingAddQuestionState<T> value)?  loading,TResult Function( SuccessAddQuestionState<T> value)?  success,TResult Function( ChoicesChangedAddQuestionState<T> value)?  choicesChanged,TResult Function( ErrorAddQuestionState<T> value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InitialAddQuestionState() when initial != null:
return initial(_that);case LoadingAddQuestionState() when loading != null:
return loading(_that);case SuccessAddQuestionState() when success != null:
return success(_that);case ChoicesChangedAddQuestionState() when choicesChanged != null:
return choicesChanged(_that);case ErrorAddQuestionState() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InitialAddQuestionState<T> value)  initial,required TResult Function( LoadingAddQuestionState<T> value)  loading,required TResult Function( SuccessAddQuestionState<T> value)  success,required TResult Function( ChoicesChangedAddQuestionState<T> value)  choicesChanged,required TResult Function( ErrorAddQuestionState<T> value)  error,}){
final _that = this;
switch (_that) {
case InitialAddQuestionState():
return initial(_that);case LoadingAddQuestionState():
return loading(_that);case SuccessAddQuestionState():
return success(_that);case ChoicesChangedAddQuestionState():
return choicesChanged(_that);case ErrorAddQuestionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InitialAddQuestionState<T> value)?  initial,TResult? Function( LoadingAddQuestionState<T> value)?  loading,TResult? Function( SuccessAddQuestionState<T> value)?  success,TResult? Function( ChoicesChangedAddQuestionState<T> value)?  choicesChanged,TResult? Function( ErrorAddQuestionState<T> value)?  error,}){
final _that = this;
switch (_that) {
case InitialAddQuestionState() when initial != null:
return initial(_that);case LoadingAddQuestionState() when loading != null:
return loading(_that);case SuccessAddQuestionState() when success != null:
return success(_that);case ChoicesChangedAddQuestionState() when choicesChanged != null:
return choicesChanged(_that);case ErrorAddQuestionState() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( T data)?  success,TResult Function( List<ChoiceModel> choices)?  choicesChanged,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InitialAddQuestionState() when initial != null:
return initial();case LoadingAddQuestionState() when loading != null:
return loading();case SuccessAddQuestionState() when success != null:
return success(_that.data);case ChoicesChangedAddQuestionState() when choicesChanged != null:
return choicesChanged(_that.choices);case ErrorAddQuestionState() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( T data)  success,required TResult Function( List<ChoiceModel> choices)  choicesChanged,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case InitialAddQuestionState():
return initial();case LoadingAddQuestionState():
return loading();case SuccessAddQuestionState():
return success(_that.data);case ChoicesChangedAddQuestionState():
return choicesChanged(_that.choices);case ErrorAddQuestionState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( T data)?  success,TResult? Function( List<ChoiceModel> choices)?  choicesChanged,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case InitialAddQuestionState() when initial != null:
return initial();case LoadingAddQuestionState() when loading != null:
return loading();case SuccessAddQuestionState() when success != null:
return success(_that.data);case ChoicesChangedAddQuestionState() when choicesChanged != null:
return choicesChanged(_that.choices);case ErrorAddQuestionState() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class InitialAddQuestionState<T> implements AddQuestionState<T> {
  const InitialAddQuestionState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InitialAddQuestionState<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddQuestionState<$T>.initial()';
}


}




/// @nodoc


class LoadingAddQuestionState<T> implements AddQuestionState<T> {
  const LoadingAddQuestionState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingAddQuestionState<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddQuestionState<$T>.loading()';
}


}




/// @nodoc


class SuccessAddQuestionState<T> implements AddQuestionState<T> {
  const SuccessAddQuestionState(this.data);
  

 final  T data;

/// Create a copy of AddQuestionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessAddQuestionStateCopyWith<T, SuccessAddQuestionState<T>> get copyWith => _$SuccessAddQuestionStateCopyWithImpl<T, SuccessAddQuestionState<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessAddQuestionState<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'AddQuestionState<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessAddQuestionStateCopyWith<T,$Res> implements $AddQuestionStateCopyWith<T, $Res> {
  factory $SuccessAddQuestionStateCopyWith(SuccessAddQuestionState<T> value, $Res Function(SuccessAddQuestionState<T>) _then) = _$SuccessAddQuestionStateCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessAddQuestionStateCopyWithImpl<T,$Res>
    implements $SuccessAddQuestionStateCopyWith<T, $Res> {
  _$SuccessAddQuestionStateCopyWithImpl(this._self, this._then);

  final SuccessAddQuestionState<T> _self;
  final $Res Function(SuccessAddQuestionState<T>) _then;

/// Create a copy of AddQuestionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessAddQuestionState<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class ChoicesChangedAddQuestionState<T> implements AddQuestionState<T> {
  const ChoicesChangedAddQuestionState(final  List<ChoiceModel> choices): _choices = choices;
  

 final  List<ChoiceModel> _choices;
 List<ChoiceModel> get choices {
  if (_choices is EqualUnmodifiableListView) return _choices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_choices);
}


/// Create a copy of AddQuestionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChoicesChangedAddQuestionStateCopyWith<T, ChoicesChangedAddQuestionState<T>> get copyWith => _$ChoicesChangedAddQuestionStateCopyWithImpl<T, ChoicesChangedAddQuestionState<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChoicesChangedAddQuestionState<T>&&const DeepCollectionEquality().equals(other._choices, _choices));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_choices));

@override
String toString() {
  return 'AddQuestionState<$T>.choicesChanged(choices: $choices)';
}


}

/// @nodoc
abstract mixin class $ChoicesChangedAddQuestionStateCopyWith<T,$Res> implements $AddQuestionStateCopyWith<T, $Res> {
  factory $ChoicesChangedAddQuestionStateCopyWith(ChoicesChangedAddQuestionState<T> value, $Res Function(ChoicesChangedAddQuestionState<T>) _then) = _$ChoicesChangedAddQuestionStateCopyWithImpl;
@useResult
$Res call({
 List<ChoiceModel> choices
});




}
/// @nodoc
class _$ChoicesChangedAddQuestionStateCopyWithImpl<T,$Res>
    implements $ChoicesChangedAddQuestionStateCopyWith<T, $Res> {
  _$ChoicesChangedAddQuestionStateCopyWithImpl(this._self, this._then);

  final ChoicesChangedAddQuestionState<T> _self;
  final $Res Function(ChoicesChangedAddQuestionState<T>) _then;

/// Create a copy of AddQuestionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? choices = null,}) {
  return _then(ChoicesChangedAddQuestionState<T>(
null == choices ? _self._choices : choices // ignore: cast_nullable_to_non_nullable
as List<ChoiceModel>,
  ));
}


}

/// @nodoc


class ErrorAddQuestionState<T> implements AddQuestionState<T> {
  const ErrorAddQuestionState({required this.message});
  

 final  String message;

/// Create a copy of AddQuestionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorAddQuestionStateCopyWith<T, ErrorAddQuestionState<T>> get copyWith => _$ErrorAddQuestionStateCopyWithImpl<T, ErrorAddQuestionState<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorAddQuestionState<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AddQuestionState<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorAddQuestionStateCopyWith<T,$Res> implements $AddQuestionStateCopyWith<T, $Res> {
  factory $ErrorAddQuestionStateCopyWith(ErrorAddQuestionState<T> value, $Res Function(ErrorAddQuestionState<T>) _then) = _$ErrorAddQuestionStateCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorAddQuestionStateCopyWithImpl<T,$Res>
    implements $ErrorAddQuestionStateCopyWith<T, $Res> {
  _$ErrorAddQuestionStateCopyWithImpl(this._self, this._then);

  final ErrorAddQuestionState<T> _self;
  final $Res Function(ErrorAddQuestionState<T>) _then;

/// Create a copy of AddQuestionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorAddQuestionState<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
