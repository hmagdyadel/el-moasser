// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'competition_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CompetitionStatus<T> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompetitionStatus<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CompetitionStatus<$T>()';
}


}

/// @nodoc
class $CompetitionStatusCopyWith<T,$Res>  {
$CompetitionStatusCopyWith(CompetitionStatus<T> _, $Res Function(CompetitionStatus<T>) __);
}


/// Adds pattern-matching-related methods to [CompetitionStatus].
extension CompetitionStatusPatterns<T> on CompetitionStatus<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial<T> value)?  initial,TResult Function( Loading<T> value)?  loading,TResult Function( Empty<T> value)?  empty,TResult Function( Success<T> value)?  success,TResult Function( Error<T> value)?  error,TResult Function( ClaimSuccess<T> value)?  claimSuccess,TResult Function( ClaimSuccessWithSubjects<T> value)?  claimSuccessWithSubjects,TResult Function( RedeemLoading<T> value)?  redeemLoading,TResult Function( RedeemSuccess<T> value)?  redeemSuccess,TResult Function( RedeemError<T> value)?  redeemError,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Empty() when empty != null:
return empty(_that);case Success() when success != null:
return success(_that);case Error() when error != null:
return error(_that);case ClaimSuccess() when claimSuccess != null:
return claimSuccess(_that);case ClaimSuccessWithSubjects() when claimSuccessWithSubjects != null:
return claimSuccessWithSubjects(_that);case RedeemLoading() when redeemLoading != null:
return redeemLoading(_that);case RedeemSuccess() when redeemSuccess != null:
return redeemSuccess(_that);case RedeemError() when redeemError != null:
return redeemError(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial<T> value)  initial,required TResult Function( Loading<T> value)  loading,required TResult Function( Empty<T> value)  empty,required TResult Function( Success<T> value)  success,required TResult Function( Error<T> value)  error,required TResult Function( ClaimSuccess<T> value)  claimSuccess,required TResult Function( ClaimSuccessWithSubjects<T> value)  claimSuccessWithSubjects,required TResult Function( RedeemLoading<T> value)  redeemLoading,required TResult Function( RedeemSuccess<T> value)  redeemSuccess,required TResult Function( RedeemError<T> value)  redeemError,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case Loading():
return loading(_that);case Empty():
return empty(_that);case Success():
return success(_that);case Error():
return error(_that);case ClaimSuccess():
return claimSuccess(_that);case ClaimSuccessWithSubjects():
return claimSuccessWithSubjects(_that);case RedeemLoading():
return redeemLoading(_that);case RedeemSuccess():
return redeemSuccess(_that);case RedeemError():
return redeemError(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial<T> value)?  initial,TResult? Function( Loading<T> value)?  loading,TResult? Function( Empty<T> value)?  empty,TResult? Function( Success<T> value)?  success,TResult? Function( Error<T> value)?  error,TResult? Function( ClaimSuccess<T> value)?  claimSuccess,TResult? Function( ClaimSuccessWithSubjects<T> value)?  claimSuccessWithSubjects,TResult? Function( RedeemLoading<T> value)?  redeemLoading,TResult? Function( RedeemSuccess<T> value)?  redeemSuccess,TResult? Function( RedeemError<T> value)?  redeemError,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case Empty() when empty != null:
return empty(_that);case Success() when success != null:
return success(_that);case Error() when error != null:
return error(_that);case ClaimSuccess() when claimSuccess != null:
return claimSuccess(_that);case ClaimSuccessWithSubjects() when claimSuccessWithSubjects != null:
return claimSuccessWithSubjects(_that);case RedeemLoading() when redeemLoading != null:
return redeemLoading(_that);case RedeemSuccess() when redeemSuccess != null:
return redeemSuccess(_that);case RedeemError() when redeemError != null:
return redeemError(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  empty,TResult Function( T data)?  success,TResult Function( String message)?  error,TResult Function()?  claimSuccess,TResult Function( GiftSubjectResponse subjects)?  claimSuccessWithSubjects,TResult Function()?  redeemLoading,TResult Function()?  redeemSuccess,TResult Function( String message)?  redeemError,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case Empty() when empty != null:
return empty();case Success() when success != null:
return success(_that.data);case Error() when error != null:
return error(_that.message);case ClaimSuccess() when claimSuccess != null:
return claimSuccess();case ClaimSuccessWithSubjects() when claimSuccessWithSubjects != null:
return claimSuccessWithSubjects(_that.subjects);case RedeemLoading() when redeemLoading != null:
return redeemLoading();case RedeemSuccess() when redeemSuccess != null:
return redeemSuccess();case RedeemError() when redeemError != null:
return redeemError(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  empty,required TResult Function( T data)  success,required TResult Function( String message)  error,required TResult Function()  claimSuccess,required TResult Function( GiftSubjectResponse subjects)  claimSuccessWithSubjects,required TResult Function()  redeemLoading,required TResult Function()  redeemSuccess,required TResult Function( String message)  redeemError,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case Loading():
return loading();case Empty():
return empty();case Success():
return success(_that.data);case Error():
return error(_that.message);case ClaimSuccess():
return claimSuccess();case ClaimSuccessWithSubjects():
return claimSuccessWithSubjects(_that.subjects);case RedeemLoading():
return redeemLoading();case RedeemSuccess():
return redeemSuccess();case RedeemError():
return redeemError(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  empty,TResult? Function( T data)?  success,TResult? Function( String message)?  error,TResult? Function()?  claimSuccess,TResult? Function( GiftSubjectResponse subjects)?  claimSuccessWithSubjects,TResult? Function()?  redeemLoading,TResult? Function()?  redeemSuccess,TResult? Function( String message)?  redeemError,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case Empty() when empty != null:
return empty();case Success() when success != null:
return success(_that.data);case Error() when error != null:
return error(_that.message);case ClaimSuccess() when claimSuccess != null:
return claimSuccess();case ClaimSuccessWithSubjects() when claimSuccessWithSubjects != null:
return claimSuccessWithSubjects(_that.subjects);case RedeemLoading() when redeemLoading != null:
return redeemLoading();case RedeemSuccess() when redeemSuccess != null:
return redeemSuccess();case RedeemError() when redeemError != null:
return redeemError(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial<T> implements CompetitionStatus<T> {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CompetitionStatus<$T>.initial()';
}


}




/// @nodoc


class Loading<T> implements CompetitionStatus<T> {
  const Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CompetitionStatus<$T>.loading()';
}


}




/// @nodoc


class Empty<T> implements CompetitionStatus<T> {
  const Empty();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Empty<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CompetitionStatus<$T>.empty()';
}


}




/// @nodoc


class Success<T> implements CompetitionStatus<T> {
  const Success(this.data);
  

 final  T data;

/// Create a copy of CompetitionStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessCopyWith<T, Success<T>> get copyWith => _$SuccessCopyWithImpl<T, Success<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Success<T>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'CompetitionStatus<$T>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessCopyWith<T,$Res> implements $CompetitionStatusCopyWith<T, $Res> {
  factory $SuccessCopyWith(Success<T> value, $Res Function(Success<T>) _then) = _$SuccessCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessCopyWithImpl<T,$Res>
    implements $SuccessCopyWith<T, $Res> {
  _$SuccessCopyWithImpl(this._self, this._then);

  final Success<T> _self;
  final $Res Function(Success<T>) _then;

/// Create a copy of CompetitionStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(Success<T>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class Error<T> implements CompetitionStatus<T> {
  const Error({required this.message});
  

 final  String message;

/// Create a copy of CompetitionStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorCopyWith<T, Error<T>> get copyWith => _$ErrorCopyWithImpl<T, Error<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Error<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'CompetitionStatus<$T>.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorCopyWith<T,$Res> implements $CompetitionStatusCopyWith<T, $Res> {
  factory $ErrorCopyWith(Error<T> value, $Res Function(Error<T>) _then) = _$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorCopyWithImpl<T,$Res>
    implements $ErrorCopyWith<T, $Res> {
  _$ErrorCopyWithImpl(this._self, this._then);

  final Error<T> _self;
  final $Res Function(Error<T>) _then;

/// Create a copy of CompetitionStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(Error<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ClaimSuccess<T> implements CompetitionStatus<T> {
  const ClaimSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClaimSuccess<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CompetitionStatus<$T>.claimSuccess()';
}


}




/// @nodoc


class ClaimSuccessWithSubjects<T> implements CompetitionStatus<T> {
  const ClaimSuccessWithSubjects(this.subjects);
  

 final  GiftSubjectResponse subjects;

/// Create a copy of CompetitionStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClaimSuccessWithSubjectsCopyWith<T, ClaimSuccessWithSubjects<T>> get copyWith => _$ClaimSuccessWithSubjectsCopyWithImpl<T, ClaimSuccessWithSubjects<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClaimSuccessWithSubjects<T>&&(identical(other.subjects, subjects) || other.subjects == subjects));
}


@override
int get hashCode => Object.hash(runtimeType,subjects);

@override
String toString() {
  return 'CompetitionStatus<$T>.claimSuccessWithSubjects(subjects: $subjects)';
}


}

/// @nodoc
abstract mixin class $ClaimSuccessWithSubjectsCopyWith<T,$Res> implements $CompetitionStatusCopyWith<T, $Res> {
  factory $ClaimSuccessWithSubjectsCopyWith(ClaimSuccessWithSubjects<T> value, $Res Function(ClaimSuccessWithSubjects<T>) _then) = _$ClaimSuccessWithSubjectsCopyWithImpl;
@useResult
$Res call({
 GiftSubjectResponse subjects
});




}
/// @nodoc
class _$ClaimSuccessWithSubjectsCopyWithImpl<T,$Res>
    implements $ClaimSuccessWithSubjectsCopyWith<T, $Res> {
  _$ClaimSuccessWithSubjectsCopyWithImpl(this._self, this._then);

  final ClaimSuccessWithSubjects<T> _self;
  final $Res Function(ClaimSuccessWithSubjects<T>) _then;

/// Create a copy of CompetitionStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? subjects = null,}) {
  return _then(ClaimSuccessWithSubjects<T>(
null == subjects ? _self.subjects : subjects // ignore: cast_nullable_to_non_nullable
as GiftSubjectResponse,
  ));
}


}

/// @nodoc


class RedeemLoading<T> implements CompetitionStatus<T> {
  const RedeemLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RedeemLoading<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CompetitionStatus<$T>.redeemLoading()';
}


}




/// @nodoc


class RedeemSuccess<T> implements CompetitionStatus<T> {
  const RedeemSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RedeemSuccess<T>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CompetitionStatus<$T>.redeemSuccess()';
}


}




/// @nodoc


class RedeemError<T> implements CompetitionStatus<T> {
  const RedeemError({required this.message});
  

 final  String message;

/// Create a copy of CompetitionStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RedeemErrorCopyWith<T, RedeemError<T>> get copyWith => _$RedeemErrorCopyWithImpl<T, RedeemError<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RedeemError<T>&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'CompetitionStatus<$T>.redeemError(message: $message)';
}


}

/// @nodoc
abstract mixin class $RedeemErrorCopyWith<T,$Res> implements $CompetitionStatusCopyWith<T, $Res> {
  factory $RedeemErrorCopyWith(RedeemError<T> value, $Res Function(RedeemError<T>) _then) = _$RedeemErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$RedeemErrorCopyWithImpl<T,$Res>
    implements $RedeemErrorCopyWith<T, $Res> {
  _$RedeemErrorCopyWithImpl(this._self, this._then);

  final RedeemError<T> _self;
  final $Res Function(RedeemError<T>) _then;

/// Create a copy of CompetitionStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(RedeemError<T>(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
