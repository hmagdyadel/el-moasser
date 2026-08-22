// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teacher_subjects_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TeacherSubjectsStates<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeacherSubjectsStates<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeacherSubjectsStates<$T>()';
}


}

/// @nodoc
class $TeacherSubjectsStatesCopyWith<T,$Res>  {
$TeacherSubjectsStatesCopyWith(TeacherSubjectsStates<T> _, $Res Function(TeacherSubjectsStates<T>) __);
}


/// Adds pattern-matching-related methods to [TeacherSubjectsStates].
extension TeacherSubjectsStatesPatterns<T> on TeacherSubjectsStates<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InitialTeacherSubjects<T> value)?  initial,TResult Function( LoadingStages<T> value)?  loadingStages,TResult Function( LoadingTracks<T> value)?  loadingTracks,TResult Function( LoadedTeacherSubjects<T> value)?  loaded,TResult Function( SavingTeacherSubjects<T> value)?  saving,TResult Function( SavedTeacherSubjects<T> value)?  saved,TResult Function( ErrorTeacherSubjects<T> value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InitialTeacherSubjects() when initial != null:
return initial(_that);case LoadingStages() when loadingStages != null:
return loadingStages(_that);case LoadingTracks() when loadingTracks != null:
return loadingTracks(_that);case LoadedTeacherSubjects() when loaded != null:
return loaded(_that);case SavingTeacherSubjects() when saving != null:
return saving(_that);case SavedTeacherSubjects() when saved != null:
return saved(_that);case ErrorTeacherSubjects() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InitialTeacherSubjects<T> value)  initial,required TResult Function( LoadingStages<T> value)  loadingStages,required TResult Function( LoadingTracks<T> value)  loadingTracks,required TResult Function( LoadedTeacherSubjects<T> value)  loaded,required TResult Function( SavingTeacherSubjects<T> value)  saving,required TResult Function( SavedTeacherSubjects<T> value)  saved,required TResult Function( ErrorTeacherSubjects<T> value)  error,}){
final _that = this;
switch (_that) {
case InitialTeacherSubjects():
return initial(_that);case LoadingStages():
return loadingStages(_that);case LoadingTracks():
return loadingTracks(_that);case LoadedTeacherSubjects():
return loaded(_that);case SavingTeacherSubjects():
return saving(_that);case SavedTeacherSubjects():
return saved(_that);case ErrorTeacherSubjects():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InitialTeacherSubjects<T> value)?  initial,TResult? Function( LoadingStages<T> value)?  loadingStages,TResult? Function( LoadingTracks<T> value)?  loadingTracks,TResult? Function( LoadedTeacherSubjects<T> value)?  loaded,TResult? Function( SavingTeacherSubjects<T> value)?  saving,TResult? Function( SavedTeacherSubjects<T> value)?  saved,TResult? Function( ErrorTeacherSubjects<T> value)?  error,}){
final _that = this;
switch (_that) {
case InitialTeacherSubjects() when initial != null:
return initial(_that);case LoadingStages() when loadingStages != null:
return loadingStages(_that);case LoadingTracks() when loadingTracks != null:
return loadingTracks(_that);case LoadedTeacherSubjects() when loaded != null:
return loaded(_that);case SavingTeacherSubjects() when saving != null:
return saving(_that);case SavedTeacherSubjects() when saved != null:
return saved(_that);case ErrorTeacherSubjects() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loadingStages,TResult Function()?  loadingTracks,TResult Function( int updateIndex)?  loaded,TResult Function()?  saving,TResult Function( int updateIndex)?  saved,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InitialTeacherSubjects() when initial != null:
return initial();case LoadingStages() when loadingStages != null:
return loadingStages();case LoadingTracks() when loadingTracks != null:
return loadingTracks();case LoadedTeacherSubjects() when loaded != null:
return loaded(_that.updateIndex);case SavingTeacherSubjects() when saving != null:
return saving();case SavedTeacherSubjects() when saved != null:
return saved(_that.updateIndex);case ErrorTeacherSubjects() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loadingStages,required TResult Function()  loadingTracks,required TResult Function( int updateIndex)  loaded,required TResult Function()  saving,required TResult Function( int updateIndex)  saved,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case InitialTeacherSubjects():
return initial();case LoadingStages():
return loadingStages();case LoadingTracks():
return loadingTracks();case LoadedTeacherSubjects():
return loaded(_that.updateIndex);case SavingTeacherSubjects():
return saving();case SavedTeacherSubjects():
return saved(_that.updateIndex);case ErrorTeacherSubjects():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loadingStages,TResult? Function()?  loadingTracks,TResult? Function( int updateIndex)?  loaded,TResult? Function()?  saving,TResult? Function( int updateIndex)?  saved,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case InitialTeacherSubjects() when initial != null:
return initial();case LoadingStages() when loadingStages != null:
return loadingStages();case LoadingTracks() when loadingTracks != null:
return loadingTracks();case LoadedTeacherSubjects() when loaded != null:
return loaded(_that.updateIndex);case SavingTeacherSubjects() when saving != null:
return saving();case SavedTeacherSubjects() when saved != null:
return saved(_that.updateIndex);case ErrorTeacherSubjects() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class InitialTeacherSubjects<T> implements TeacherSubjectsStates<T> {
  const InitialTeacherSubjects();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InitialTeacherSubjects<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeacherSubjectsStates<$T>.initial()';
}


}




/// @nodoc


class LoadingStages<T> implements TeacherSubjectsStates<T> {
  const LoadingStages();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingStages<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeacherSubjectsStates<$T>.loadingStages()';
}


}




/// @nodoc


class LoadingTracks<T> implements TeacherSubjectsStates<T> {
  const LoadingTracks();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingTracks<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeacherSubjectsStates<$T>.loadingTracks()';
}


}




/// @nodoc


class LoadedTeacherSubjects<T> implements TeacherSubjectsStates<T> {
  const LoadedTeacherSubjects({this.updateIndex = 0});
  

@JsonKey() final  int updateIndex;

/// Create a copy of TeacherSubjectsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadedTeacherSubjectsCopyWith<T, LoadedTeacherSubjects<T>> get copyWith => _$LoadedTeacherSubjectsCopyWithImpl<T, LoadedTeacherSubjects<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadedTeacherSubjects<T>&&(identical(other.updateIndex, updateIndex) || other.updateIndex == updateIndex));
}


@override
int get hashCode => Object.hash(runtimeType,updateIndex);

@override
String toString() {
  return 'TeacherSubjectsStates<$T>.loaded(updateIndex: $updateIndex)';
}


}

/// @nodoc
abstract mixin class $LoadedTeacherSubjectsCopyWith<T,$Res> implements $TeacherSubjectsStatesCopyWith<T, $Res> {
  factory $LoadedTeacherSubjectsCopyWith(LoadedTeacherSubjects<T> value, $Res Function(LoadedTeacherSubjects<T>) _then) = _$LoadedTeacherSubjectsCopyWithImpl;
@useResult
$Res call({
 int updateIndex
});




}
/// @nodoc
class _$LoadedTeacherSubjectsCopyWithImpl<T,$Res>
    implements $LoadedTeacherSubjectsCopyWith<T, $Res> {
  _$LoadedTeacherSubjectsCopyWithImpl(this._self, this._then);

  final LoadedTeacherSubjects<T> _self;
  final $Res Function(LoadedTeacherSubjects<T>) _then;

/// Create a copy of TeacherSubjectsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? updateIndex = null,}) {
  return _then(LoadedTeacherSubjects<T>(
updateIndex: null == updateIndex ? _self.updateIndex : updateIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class SavingTeacherSubjects<T> implements TeacherSubjectsStates<T> {
  const SavingTeacherSubjects();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavingTeacherSubjects<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeacherSubjectsStates<$T>.saving()';
}


}




/// @nodoc


class SavedTeacherSubjects<T> implements TeacherSubjectsStates<T> {
  const SavedTeacherSubjects({this.updateIndex = 0});
  

@JsonKey() final  int updateIndex;

/// Create a copy of TeacherSubjectsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedTeacherSubjectsCopyWith<T, SavedTeacherSubjects<T>> get copyWith => _$SavedTeacherSubjectsCopyWithImpl<T, SavedTeacherSubjects<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedTeacherSubjects<T>&&(identical(other.updateIndex, updateIndex) || other.updateIndex == updateIndex));
}


@override
int get hashCode => Object.hash(runtimeType,updateIndex);

@override
String toString() {
  return 'TeacherSubjectsStates<$T>.saved(updateIndex: $updateIndex)';
}


}

/// @nodoc
abstract mixin class $SavedTeacherSubjectsCopyWith<T,$Res> implements $TeacherSubjectsStatesCopyWith<T, $Res> {
  factory $SavedTeacherSubjectsCopyWith(SavedTeacherSubjects<T> value, $Res Function(SavedTeacherSubjects<T>) _then) = _$SavedTeacherSubjectsCopyWithImpl;
@useResult
$Res call({
 int updateIndex
});




}
/// @nodoc
class _$SavedTeacherSubjectsCopyWithImpl<T,$Res>
    implements $SavedTeacherSubjectsCopyWith<T, $Res> {
  _$SavedTeacherSubjectsCopyWithImpl(this._self, this._then);

  final SavedTeacherSubjects<T> _self;
  final $Res Function(SavedTeacherSubjects<T>) _then;

/// Create a copy of TeacherSubjectsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? updateIndex = null,}) {
  return _then(SavedTeacherSubjects<T>(
updateIndex: null == updateIndex ? _self.updateIndex : updateIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ErrorTeacherSubjects<T> implements TeacherSubjectsStates<T> {
  const ErrorTeacherSubjects({required this.message});
  

 final  String message;

/// Create a copy of TeacherSubjectsStates
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorTeacherSubjectsCopyWith<T, ErrorTeacherSubjects<T>> get copyWith => _$ErrorTeacherSubjectsCopyWithImpl<T, ErrorTeacherSubjects<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorTeacherSubjects<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'TeacherSubjectsStates<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorTeacherSubjectsCopyWith<T,$Res> implements $TeacherSubjectsStatesCopyWith<T, $Res> {
  factory $ErrorTeacherSubjectsCopyWith(ErrorTeacherSubjects<T> value, $Res Function(ErrorTeacherSubjects<T>) _then) = _$ErrorTeacherSubjectsCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorTeacherSubjectsCopyWithImpl<T,$Res>
    implements $ErrorTeacherSubjectsCopyWith<T, $Res> {
  _$ErrorTeacherSubjectsCopyWithImpl(this._self, this._then);

  final ErrorTeacherSubjects<T> _self;
  final $Res Function(ErrorTeacherSubjects<T>) _then;

/// Create a copy of TeacherSubjectsStates
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorTeacherSubjects<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
