// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dictionary_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DictionaryState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DictionaryState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DictionaryState()';
}


}

/// @nodoc
class $DictionaryStateCopyWith<$Res>  {
$DictionaryStateCopyWith(DictionaryState _, $Res Function(DictionaryState) __);
}


/// Adds pattern-matching-related methods to [DictionaryState].
extension DictionaryStatePatterns on DictionaryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( LoadingDictionary value)?  loading,TResult Function( LoadingVoiceDictionary value)?  loadingVoice,TResult Function( LoadedDictionary value)?  loaded,TResult Function( EmptyInputDictionary value)?  emptyInput,TResult Function( SuccessDictionary value)?  success,TResult Function( PlayingDictionary value)?  playing,TResult Function( ErrorDictionary value)?  error,TResult Function( VocabularyDictionary value)?  vocabulary,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case LoadingDictionary() when loading != null:
return loading(_that);case LoadingVoiceDictionary() when loadingVoice != null:
return loadingVoice(_that);case LoadedDictionary() when loaded != null:
return loaded(_that);case EmptyInputDictionary() when emptyInput != null:
return emptyInput(_that);case SuccessDictionary() when success != null:
return success(_that);case PlayingDictionary() when playing != null:
return playing(_that);case ErrorDictionary() when error != null:
return error(_that);case VocabularyDictionary() when vocabulary != null:
return vocabulary(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( LoadingDictionary value)  loading,required TResult Function( LoadingVoiceDictionary value)  loadingVoice,required TResult Function( LoadedDictionary value)  loaded,required TResult Function( EmptyInputDictionary value)  emptyInput,required TResult Function( SuccessDictionary value)  success,required TResult Function( PlayingDictionary value)  playing,required TResult Function( ErrorDictionary value)  error,required TResult Function( VocabularyDictionary value)  vocabulary,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case LoadingDictionary():
return loading(_that);case LoadingVoiceDictionary():
return loadingVoice(_that);case LoadedDictionary():
return loaded(_that);case EmptyInputDictionary():
return emptyInput(_that);case SuccessDictionary():
return success(_that);case PlayingDictionary():
return playing(_that);case ErrorDictionary():
return error(_that);case VocabularyDictionary():
return vocabulary(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( LoadingDictionary value)?  loading,TResult? Function( LoadingVoiceDictionary value)?  loadingVoice,TResult? Function( LoadedDictionary value)?  loaded,TResult? Function( EmptyInputDictionary value)?  emptyInput,TResult? Function( SuccessDictionary value)?  success,TResult? Function( PlayingDictionary value)?  playing,TResult? Function( ErrorDictionary value)?  error,TResult? Function( VocabularyDictionary value)?  vocabulary,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case LoadingDictionary() when loading != null:
return loading(_that);case LoadingVoiceDictionary() when loadingVoice != null:
return loadingVoice(_that);case LoadedDictionary() when loaded != null:
return loaded(_that);case EmptyInputDictionary() when emptyInput != null:
return emptyInput(_that);case SuccessDictionary() when success != null:
return success(_that);case PlayingDictionary() when playing != null:
return playing(_that);case ErrorDictionary() when error != null:
return error(_that);case VocabularyDictionary() when vocabulary != null:
return vocabulary(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  loadingVoice,TResult Function()?  loaded,TResult Function()?  emptyInput,TResult Function( dynamic data)?  success,TResult Function( String? currentPlayingPath)?  playing,TResult Function( String message,  bool? errorType)?  error,TResult Function( List<DictionaryDataModel> items,  Set<int> visibleIndices)?  vocabulary,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case LoadingDictionary() when loading != null:
return loading();case LoadingVoiceDictionary() when loadingVoice != null:
return loadingVoice();case LoadedDictionary() when loaded != null:
return loaded();case EmptyInputDictionary() when emptyInput != null:
return emptyInput();case SuccessDictionary() when success != null:
return success(_that.data);case PlayingDictionary() when playing != null:
return playing(_that.currentPlayingPath);case ErrorDictionary() when error != null:
return error(_that.message,_that.errorType);case VocabularyDictionary() when vocabulary != null:
return vocabulary(_that.items,_that.visibleIndices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  loadingVoice,required TResult Function()  loaded,required TResult Function()  emptyInput,required TResult Function( dynamic data)  success,required TResult Function( String? currentPlayingPath)  playing,required TResult Function( String message,  bool? errorType)  error,required TResult Function( List<DictionaryDataModel> items,  Set<int> visibleIndices)  vocabulary,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case LoadingDictionary():
return loading();case LoadingVoiceDictionary():
return loadingVoice();case LoadedDictionary():
return loaded();case EmptyInputDictionary():
return emptyInput();case SuccessDictionary():
return success(_that.data);case PlayingDictionary():
return playing(_that.currentPlayingPath);case ErrorDictionary():
return error(_that.message,_that.errorType);case VocabularyDictionary():
return vocabulary(_that.items,_that.visibleIndices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  loadingVoice,TResult? Function()?  loaded,TResult? Function()?  emptyInput,TResult? Function( dynamic data)?  success,TResult? Function( String? currentPlayingPath)?  playing,TResult? Function( String message,  bool? errorType)?  error,TResult? Function( List<DictionaryDataModel> items,  Set<int> visibleIndices)?  vocabulary,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case LoadingDictionary() when loading != null:
return loading();case LoadingVoiceDictionary() when loadingVoice != null:
return loadingVoice();case LoadedDictionary() when loaded != null:
return loaded();case EmptyInputDictionary() when emptyInput != null:
return emptyInput();case SuccessDictionary() when success != null:
return success(_that.data);case PlayingDictionary() when playing != null:
return playing(_that.currentPlayingPath);case ErrorDictionary() when error != null:
return error(_that.message,_that.errorType);case VocabularyDictionary() when vocabulary != null:
return vocabulary(_that.items,_that.visibleIndices);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements DictionaryState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DictionaryState.initial()';
}


}




/// @nodoc


class LoadingDictionary implements DictionaryState {
  const LoadingDictionary();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingDictionary);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DictionaryState.loading()';
}


}




/// @nodoc


class LoadingVoiceDictionary implements DictionaryState {
  const LoadingVoiceDictionary();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingVoiceDictionary);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DictionaryState.loadingVoice()';
}


}




/// @nodoc


class LoadedDictionary implements DictionaryState {
  const LoadedDictionary();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadedDictionary);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DictionaryState.loaded()';
}


}




/// @nodoc


class EmptyInputDictionary implements DictionaryState {
  const EmptyInputDictionary();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptyInputDictionary);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DictionaryState.emptyInput()';
}


}




/// @nodoc


class SuccessDictionary implements DictionaryState {
  const SuccessDictionary(this.data);
  

 final  dynamic data;

/// Create a copy of DictionaryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessDictionaryCopyWith<SuccessDictionary> get copyWith => _$SuccessDictionaryCopyWithImpl<SuccessDictionary>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SuccessDictionary&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'DictionaryState.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessDictionaryCopyWith<$Res> implements $DictionaryStateCopyWith<$Res> {
  factory $SuccessDictionaryCopyWith(SuccessDictionary value, $Res Function(SuccessDictionary) _then) = _$SuccessDictionaryCopyWithImpl;
@useResult
$Res call({
 dynamic data
});




}
/// @nodoc
class _$SuccessDictionaryCopyWithImpl<$Res>
    implements $SuccessDictionaryCopyWith<$Res> {
  _$SuccessDictionaryCopyWithImpl(this._self, this._then);

  final SuccessDictionary _self;
  final $Res Function(SuccessDictionary) _then;

/// Create a copy of DictionaryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(SuccessDictionary(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}

/// @nodoc


class PlayingDictionary implements DictionaryState {
  const PlayingDictionary({required this.currentPlayingPath});
  

 final  String? currentPlayingPath;

/// Create a copy of DictionaryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayingDictionaryCopyWith<PlayingDictionary> get copyWith => _$PlayingDictionaryCopyWithImpl<PlayingDictionary>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayingDictionary&&(identical(other.currentPlayingPath, currentPlayingPath) || other.currentPlayingPath == currentPlayingPath));
}


@override
int get hashCode => Object.hash(runtimeType,currentPlayingPath);

@override
String toString() {
  return 'DictionaryState.playing(currentPlayingPath: $currentPlayingPath)';
}


}

/// @nodoc
abstract mixin class $PlayingDictionaryCopyWith<$Res> implements $DictionaryStateCopyWith<$Res> {
  factory $PlayingDictionaryCopyWith(PlayingDictionary value, $Res Function(PlayingDictionary) _then) = _$PlayingDictionaryCopyWithImpl;
@useResult
$Res call({
 String? currentPlayingPath
});




}
/// @nodoc
class _$PlayingDictionaryCopyWithImpl<$Res>
    implements $PlayingDictionaryCopyWith<$Res> {
  _$PlayingDictionaryCopyWithImpl(this._self, this._then);

  final PlayingDictionary _self;
  final $Res Function(PlayingDictionary) _then;

/// Create a copy of DictionaryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? currentPlayingPath = freezed,}) {
  return _then(PlayingDictionary(
currentPlayingPath: freezed == currentPlayingPath ? _self.currentPlayingPath : currentPlayingPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class ErrorDictionary implements DictionaryState {
  const ErrorDictionary({required this.message, this.errorType});
  

 final  String message;
 final  bool? errorType;

/// Create a copy of DictionaryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorDictionaryCopyWith<ErrorDictionary> get copyWith => _$ErrorDictionaryCopyWithImpl<ErrorDictionary>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorDictionary&&(identical(other.message, message) || other.message == message)&&(identical(other.errorType, errorType) || other.errorType == errorType));
}


@override
int get hashCode => Object.hash(runtimeType,message,errorType);

@override
String toString() {
  return 'DictionaryState.error(message: $message, errorType: $errorType)';
}


}

/// @nodoc
abstract mixin class $ErrorDictionaryCopyWith<$Res> implements $DictionaryStateCopyWith<$Res> {
  factory $ErrorDictionaryCopyWith(ErrorDictionary value, $Res Function(ErrorDictionary) _then) = _$ErrorDictionaryCopyWithImpl;
@useResult
$Res call({
 String message, bool? errorType
});




}
/// @nodoc
class _$ErrorDictionaryCopyWithImpl<$Res>
    implements $ErrorDictionaryCopyWith<$Res> {
  _$ErrorDictionaryCopyWithImpl(this._self, this._then);

  final ErrorDictionary _self;
  final $Res Function(ErrorDictionary) _then;

/// Create a copy of DictionaryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,Object? errorType = freezed,}) {
  return _then(ErrorDictionary(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,errorType: freezed == errorType ? _self.errorType : errorType // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

/// @nodoc


class VocabularyDictionary implements DictionaryState {
  const VocabularyDictionary({required final  List<DictionaryDataModel> items, required final  Set<int> visibleIndices}): _items = items,_visibleIndices = visibleIndices;
  

 final  List<DictionaryDataModel> _items;
 List<DictionaryDataModel> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  Set<int> _visibleIndices;
 Set<int> get visibleIndices {
  if (_visibleIndices is EqualUnmodifiableSetView) return _visibleIndices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_visibleIndices);
}


/// Create a copy of DictionaryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VocabularyDictionaryCopyWith<VocabularyDictionary> get copyWith => _$VocabularyDictionaryCopyWithImpl<VocabularyDictionary>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VocabularyDictionary&&const DeepCollectionEquality().equals(other._items, _items)&&const DeepCollectionEquality().equals(other._visibleIndices, _visibleIndices));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_visibleIndices));

@override
String toString() {
  return 'DictionaryState.vocabulary(items: $items, visibleIndices: $visibleIndices)';
}


}

/// @nodoc
abstract mixin class $VocabularyDictionaryCopyWith<$Res> implements $DictionaryStateCopyWith<$Res> {
  factory $VocabularyDictionaryCopyWith(VocabularyDictionary value, $Res Function(VocabularyDictionary) _then) = _$VocabularyDictionaryCopyWithImpl;
@useResult
$Res call({
 List<DictionaryDataModel> items, Set<int> visibleIndices
});




}
/// @nodoc
class _$VocabularyDictionaryCopyWithImpl<$Res>
    implements $VocabularyDictionaryCopyWith<$Res> {
  _$VocabularyDictionaryCopyWithImpl(this._self, this._then);

  final VocabularyDictionary _self;
  final $Res Function(VocabularyDictionary) _then;

/// Create a copy of DictionaryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? items = null,Object? visibleIndices = null,}) {
  return _then(VocabularyDictionary(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<DictionaryDataModel>,visibleIndices: null == visibleIndices ? _self._visibleIndices : visibleIndices // ignore: cast_nullable_to_non_nullable
as Set<int>,
  ));
}


}

// dart format on
