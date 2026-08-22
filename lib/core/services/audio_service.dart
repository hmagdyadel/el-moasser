
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;

  late final AudioPlayer audioPlayer;
  bool _isDisposed = false;
  StreamSubscription? _completionSubscription;

  AudioService._internal() {
    audioPlayer = AudioPlayer();
  }

  String? _currentSrc;

  Future<void> playAudio({
    required String src,
    double volume = 1.0,
    bool isAsset = true,
    Duration? initialPosition,
    VoidCallback? onComplete,
  }) async {
    if (_isDisposed) return;
    try {
      await _completionSubscription?.cancel();
      _completionSubscription = null;
      if (_currentSrc != src) {
        _currentSrc = src;
        await audioPlayer.stop();
        await audioPlayer.setVolume(volume);
        await audioPlayer.setLoopMode(LoopMode.off);
        debugPrint("this will be the src $src");
        if (isAsset) {
          await audioPlayer.setAsset(src);
        } else {
          await audioPlayer.setUrl(src);
        }
      }else {
        // ✅ Same src — reset so replay works after completion
        await audioPlayer.seek(Duration.zero);
      }

      if (initialPosition != null) {
        await audioPlayer.seek(initialPosition);
      }
      if (onComplete != null) {
        _completionSubscription = audioPlayer.playerStateStream
            .where((s) => s.processingState == ProcessingState.completed)
            .listen((_) {
          onComplete();
          _completionSubscription?.cancel();
          _completionSubscription = null;
        });
      }

      await audioPlayer.play();
    } catch (e) {
      debugPrint('Safe play error: $e');
    }
  }

  /// Loads audio at [initialPosition] but does NOT start playing.
  /// The user must press play manually.
  Future<void> loadAudioPaused({
    required String src,
    Duration? initialPosition,
    double volume = 1.0,
  }) async {
    if (_isDisposed) return;

    try {
      await _completionSubscription?.cancel();
      _completionSubscription = null;
      if (_currentSrc != src) {
        _currentSrc = src;
        await audioPlayer.stop();
        await audioPlayer.setVolume(volume);
        await audioPlayer.setLoopMode(LoopMode.off);
        debugPrint("🎧 loadAudioPaused: loading $src");
        await audioPlayer.setUrl(src);
      } else {
        // Same source — just stop where it was
        await audioPlayer.pause();
      }

      if (initialPosition != null && initialPosition.inMilliseconds > 0) {
        await audioPlayer.seek(initialPosition);
        debugPrint("🎧 loadAudioPaused: seek to ${initialPosition.inSeconds}s");
      }
      // Do NOT call audioPlayer.play() — stays paused
    } catch (e) {
      debugPrint('loadAudioPaused error: $e');
    }
  }

  Future<void> stopAudio() async {
    if (_isDisposed) return;

    try {
      await _completionSubscription?.cancel();
      _completionSubscription = null;
      await audioPlayer.stop();
    } catch (e) {
      debugPrint('Safe stop error: $e');
    }
  }
  // void shiftPlaying(){
  //   if (audioPlayer.playing) {
  //     audioPlayer.pause();
  //   }
  //   else{
  //     audioPlayer.play();
  //   }
  // }

  // ⚠️ DO NOT call this from screens
  Future<void> disposeAppLevel() async {
    _isDisposed = true;
    await _completionSubscription?.cancel();
    await audioPlayer.dispose();
  }
}
