import 'package:el_moasser_app/features/dictionary/data/models/dictionary_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'dictionary_state.freezed.dart';

@freezed
class DictionaryState with _$DictionaryState {
  const factory DictionaryState.initial() = _Initial;
  const factory DictionaryState.loading() = LoadingDictionary;
  const factory DictionaryState.loadingVoice() = LoadingVoiceDictionary;
  const factory DictionaryState.loaded() = LoadedDictionary;
  const factory DictionaryState.emptyInput() = EmptyInputDictionary;
  const factory DictionaryState.success(dynamic data) = SuccessDictionary;
  const factory DictionaryState.playing({required String? currentPlayingPath}) = PlayingDictionary;
  const factory DictionaryState.error({required String message, bool? errorType}) = ErrorDictionary;
  const factory DictionaryState.vocabulary({
    required List<DictionaryDataModel> items,
    required Set<int> visibleIndices,
  }) = VocabularyDictionary;}