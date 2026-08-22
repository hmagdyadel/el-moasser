import 'package:el_moasser_app/core/networking/api_result.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/services/audio_service.dart';
import '../data/models/dictionary_response.dart';
import '../data/repo/dictionary_repo.dart';
import 'dictionary_state.dart';


class DictionaryCubit extends Cubit<DictionaryState> {
  final DictionaryRepo _dictionaryRepo;

  DictionaryCubit(this._dictionaryRepo) : super(const DictionaryState.initial());

  List<DictionaryDataModel>? dictionarySections;
  String? currentPlayingPath;
  bool _isProcessingAudio = false;

  void getDictionaryData(String referenceId) async {
    try {
      emit(DictionaryState.loading());

      final response = await _dictionaryRepo.getDictionaryData(referenceId);

      response.when(
        success: (data) {
          dictionarySections = data ?? [];
          emit(DictionaryState.vocabulary(items: dictionarySections!, visibleIndices: {}));
        },
        failure: (error) {
          emit(DictionaryState.error(
            message: error.errorMessage??"",
          ));
        },
      );
    } catch (e) {
      emit(DictionaryState.error(
        message: e.toString(),
      ));
    }
  }

  void toggleVisibility(int index) {
    if (state is! VocabularyDictionary) return;
    final currentState = state as VocabularyDictionary;
    final currentVisibility = Set<int>.from(currentState.visibleIndices);
    if (currentVisibility.contains(index)) {
      currentVisibility.remove(index);
    } else {
      currentVisibility.add(index);
    }
    emit(currentState.copyWith(visibleIndices: currentVisibility));
  }

  Future<void> playAudio(AssignedWordsModel item) async {
    if (_isProcessingAudio) return;
    _isProcessingAudio = true;

    try {
      final audioPath = item.wordSoundPath ?? "";
      if (audioPath.isEmpty) return;

      if (currentPlayingPath == audioPath && item.isPlaying == true) {
        await AudioService().stopAudio();
        _setAllAudioStopped();
        currentPlayingPath = null;
        emit(DictionaryState.loaded());
        return;
      }

      if (currentPlayingPath != null) {
        await AudioService().stopAudio();
      }
      _setAllAudioStopped();

      item.soundLoading = true;
      item.isPlaying = false;
      emit(DictionaryState.loadingVoice());

      bool completedBeforeReturn = false;
      await AudioService().playAudio(
        src: audioPath,
        isAsset: false,
        onComplete: () {
          completedBeforeReturn = true;
          if (isClosed) return;
          item.isPlaying = false;
          item.soundLoading = false; // ✅ add this
          currentPlayingPath = null;
          emit(DictionaryState.loaded());
        },
      );

      if (!completedBeforeReturn) {
        item.soundLoading = false;
        item.isPlaying = true;
        currentPlayingPath = audioPath;
        emit(DictionaryState.playing(currentPlayingPath: audioPath));
      } else {
        item.soundLoading = false; // ✅ add this — clears it if onComplete already fired
      }

    } catch (e) {
      debugPrint('❌ [Cubit] Error: $e');
      _setAllAudioStopped();
      currentPlayingPath = null;
      emit(DictionaryState.error(message: "Failed to play audio"));
    } finally {
      _isProcessingAudio = false;
    }
  }

  void _setAllAudioStopped() {
    dictionarySections?.forEach((section) {
      section.assignedWordsList?.forEach((word) {
        word.isPlaying = false;
        word.soundLoading = false; // 👈 also clear loading flag
      });
    });
  }

}
