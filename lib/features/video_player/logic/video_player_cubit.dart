import 'dart:async';
import 'dart:math';

import 'package:better_player_plus/better_player_plus.dart';
// ignore: implementation_imports
import 'package:better_player_plus/src/enum/aspect_enum.dart';
import 'package:el_moasser_app/core/constants/api_keys.dart';
import 'package:el_moasser_app/core/helpers/app_settings.dart';
import 'package:el_moasser_app/features/lesson_contents/data/models/lesson_contents_response.dart';
import 'package:el_moasser_app/features/lesson_contents/data/repos/lesson_contents_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../../core/networking/api_result.dart';
import '../../quiz/data/models/question_group_model.dart';
import '../../quiz/data/models/video_data_response.dart';
import '../data/models/change_arguments.dart';
import '../ui/overlay_widget.dart';
import 'video_player_states.dart';

class VideoPlayerCubit extends Cubit<VideoPlayerState> {
  final LessonContentsRepo _lessonContentsRepo;

  VideoPlayerCubit(this._lessonContentsRepo) : super(const VideoPlayerState.initial());

  BetterPlayerController? controller;
  VideoDataResponse? videoData;
  bool showLogo = false;
  ChangeArguments changeArguments = ChangeArguments(
    isPlaying: true,
    showControls: false,
    showChapters: false,
    showLogo: false,
    showIntro: false,
  );

  //AnimationController? lottieController;

  /// Voice-over that plays alongside the Lottie intro. Its lifetime is tied to
  /// the intro: it starts with the animation and is stopped/released the moment
  /// the intro finishes, so it can never bleed into the video's own audio.
  AudioPlayer? _introAudioPlayer;
  bool _introAudioLoading = false;

  Timer? _hideControlsTimer;
  void Function(BetterPlayerEvent)? _eventListener;
  Duration? _pendingStartPosition;
  bool _pauseAfterInit = false;
  /// Tracks whether the Lottie intro has already been played at least once.
  /// Prevents it from replaying when toggling voice/video mode.
  bool _introHasBeenShown = false;

  final GlobalKey overlayKey = GlobalKey();
  int _currentIndexStops = 0;
  List<QuestionGroupModel>? _currentGroups;
  bool atTheEnd=false;


  int? _blockQuestionsUntilSeconds;

  List<BetterPlayerAsmsAudioTrack>? tracks;

  //LearningObjectModel? _videoArgument;

  /// Index of the first question group that still lies ahead of [position].
  ///
  /// Groups are triggered with `position >= stopAt`, so a group whose stopAt is
  /// at or before [position] has already been shown and must not fire again.
  /// Returns `groups.length` when every group is behind [position].
  int _stopIndexForPosition(
    Duration position,
    List<QuestionGroupModel> groups,
  ) {
    final seconds = position.inSeconds;
    for (int i = 0; i < groups.length; i++) {
      if ((groups[i].stopAt ?? -1) > seconds) return i;
    }
    return groups.length;
  }

  // ================================
  // Initialize Video
  // ================================
  Future<void> initializeVideo(
    LearningObjectModel arguments,
    List<QuestionGroupModel> questionGroups, {
    Duration? startPosition,
    bool pauseAfterInit = false,
    /// When non-null, overrides the autoPlay setting from AppSettings.
    /// Used by [toggleVoiceOnly] to preserve the current play state.
    bool? overridePlayState,
  }) async {
    //_videoArgument = arguments;

    // Enable wakelock to prevent screen sleep
    WakelockPlus.enable();
    _pendingStartPosition = startPosition;
    _pauseAfterInit = pauseAfterInit;
    _currentGroups = questionGroups;
    _blockQuestionsUntilSeconds = null; // clear any leftover seek-guard

    // A re-init at an explicit position (voice/video toggle) is a continuation
    // of the same session, so question progress must survive it. A re-init
    // without a position is a fresh start and resets everything.
    if (startPosition == null) {
      _currentIndexStops = 0;
      _pendingSkippedQuestions.clear();
    } else {
      _currentIndexStops = _stopIndexForPosition(startPosition, questionGroups);
    }

    debugPrint("🎬 initializeVideo: emitting loading...");
    emit(const VideoPlayerState.loading());

    try {
      if (controller != null) {
        final oldController = controller;
        controller = null;

        if (_eventListener != null) {
          oldController!.removeEventsListener(_eventListener!);
        }

        oldController!.pause();
        oldController.dispose();
      }

      await Future.delayed(const Duration(milliseconds: 100));

      final url = changeArguments.voiceOnly
           ? (arguments.audioStreamUrl ?? arguments.mediaFile ?? "")
           : (arguments.streamingUrl ?? arguments.mediaFile ?? "");

   //final url = "https://api.gps.com.eg/stg/video/merged/masters/2708/video.m3u8";
      String resolution = await AppSettings.getVideoQuality();
      debugPrint("resolution $resolution");
      var header={
        "x-service-key": ApiKeys.videoServiceKey,
        "x-api-key": ApiKeys.videoApiKey,
      };
      if(resolution !="auto"){
        header['resolution']="${resolution}p";
      }
      debugPrint("TESTING URL: $url");
      // Header values are credentials — never logged, since device logs are
      // readable by other tooling on the device.
      final dataSource = BetterPlayerDataSource(
        BetterPlayerDataSourceType.network,
        url,

        videoFormat: BetterPlayerVideoFormat.hls,

        headers: header,
        // subtitles: [
        //   BetterPlayerSubtitlesSource(
        //     type: BetterPlayerSubtitlesSourceType.network,
        //     urls: ["https://raw.githubusercontent.com/minanadyzarifnasef/minanadyzarifnasef/refs/heads/main/test.vtt"],
        //     name: "English",
        //   ),
        // ]
      );

    //  debugPrint("headers is ${dataSource.headers.toString()}");
      final bool settingsAutoPlay = await AppSettings.getVideoAutoPlay();
      // If the caller provides an override (e.g. voice/video toggle), use it;
      // otherwise fall back to the user's autoPlay preference from settings.
      final bool effectiveAutoPlay = overridePlayState ?? settingsAutoPlay;
      final isIntroLottie = (videoData?.videoMetadata?.watermarkPath ?? '').toLowerCase().contains('.json');

      // Mark whether we have a lottie intro; never auto-start the video during it.
      // Only show the intro once — not when toggling between voice and video mode.
      final bool shouldShowIntro = isIntroLottie && !_introHasBeenShown;
      if (shouldShowIntro) _introHasBeenShown = true;
      changeArguments = changeArguments.copyWith(showIntro: shouldShowIntro);


      controller = BetterPlayerController(
        BetterPlayerConfiguration(
          fit: BoxFit.contain,
          aspectRatioIOS: AspectRatioTypeIOS.aspect,
          // Video must never auto-play while the lottie intro is active.
          // When there is no intro, respect the effective play state.
          autoPlay: isIntroLottie ? false : effectiveAutoPlay,

          allowedScreenSleep: false,

          // subtitlesConfiguration:BetterPlayerSubtitlesConfiguration(
          //   fontSize: 16,
          //   fontColor: Colors.white,
          //   outlineColor: Colors.black,
          //   backgroundColor: Colors.black.withValues(alpha: 0.9),
          //   leftPadding: 20,
          //   rightPadding: 20,
          //
          //
          // ) ,

          overlay: OverlayWidget(
            videoArguments: arguments,
            questions: questionGroups,
          ),
          controlsConfiguration: const BetterPlayerControlsConfiguration(
            showControls: false,
            enableSkips: false,
            enableFullscreen: false,
            enableAudioTracks: true,
            enableSubtitles: true,

            enableMute: false,
            enableProgressBar: false,
            enablePlayPause: false,
          ),
        ),
        betterPlayerDataSource: dataSource,
      );
      // controller?.setResolution("720p");
      _eventListener = (event) => _onPlayerEvent(event, questionGroups);
      controller?.addEventsListener(_eventListener!);
      // The controller has only just been constructed and has not loaded its
      // data source yet, so its value is still empty. Reading position/duration
      // off it here reported 0:00 and wiped the very position the caller asked
      // to resume from — which a second toggle then fell back to, losing the
      // place entirely. A re-init at a position keeps both until the real
      // values arrive with the first progress event; a fresh start is 0.
      changeArguments = changeArguments.copyWith(
        duration: startPosition != null ? changeArguments.duration : Duration.zero,
        position: startPosition ?? Duration.zero,
        isPlaying: effectiveAutoPlay,
        isBookmarked: arguments.isBookmarked ?? false,
      );

      emit(
        VideoPlayerState.ready(
          controller: controller!,
          changes: changeArguments,
        ),
      );

      triggerTimerForRemoveControl();
      _triggerUserCodeTimer();
    } catch (e, stack) {
      debugPrint("❌ initializeVideo error: $e\n$stack");
      emit(VideoPlayerState.error(message: "Error initializing player: $e"));
    }
  }

  // ================================
  // Player Events
  // ================================
  void _onPlayerEvent(
    BetterPlayerEvent event,
    List<QuestionGroupModel> groups,
  ) {
    //debugPrint("🎬 PLAYER EVENT: ${event.betterPlayerEventType} | Position: ${controller?.videoPlayerController?.value.position}");
    if (event.betterPlayerEventType == BetterPlayerEventType.exception) {
      //debugPrint("🎬 BetterPlayer Exception: ${event.parameters}");
      // Attempt retry after a small delay to allow network to stabilize
      Future.delayed(const Duration(seconds: 2), () {
        if (controller != null && !isClosed) {
          //debugPrint("🎬 Attempting to retry data source...");
          controller!.retryDataSource();
        }
      });
    }

    if (event.betterPlayerEventType == BetterPlayerEventType.initialized) {
      atTheEnd=false;

      final bool hadPendingSeek = _pendingStartPosition != null;
      if (hadPendingSeek) {
        final seekTarget = _pendingStartPosition!;
        _pendingStartPosition = null;

        // seekTo pauses the player internally; after it resolves we
        // explicitly restore the intended play/pause state.
        controller?.seekTo(seekTarget).then((_) {
          if (isClosed) return;
          if (_pauseAfterInit || changeArguments.showIntro) {
            _pauseAfterInit = false;
            controller?.pause();
          } else if (changeArguments.isPlaying) {
            controller?.play();
          }
        });
      }

      // _pauseAfterInit: explicit caller-requested pause (e.g. voice-only toggle).
      if (_pauseAfterInit) {
        if (!hadPendingSeek) {
          // No seek pending — apply the pause immediately.
          _pauseAfterInit = false;
          controller?.pause();
          changeArguments = changeArguments.copyWith(isPlaying: false);
          final currentState = state;
          if (currentState is VideoPlayerReady) {
            emit(currentState.copyWith(changes: changeArguments));
          }
        }
        // If hadPendingSeek the seekTo callback above will handle it.
      }
      else if (changeArguments.showIntro) {
        // Always keep the video paused during the lottie intro, but do NOT
        // touch isPlaying — that flag is owned by the Lottie AnimationController
        // (overlay's BlocListener) and reflects the user's autoPlay preference.
        controller?.pause();
      }

      if (controller != null) {
        tracks = controller!.betterPlayerAsmsAudioTracks ?? [];
      } else {
        debugPrint("controller No audio tracks found");
      }
      final subtitles = controller?.betterPlayerSubtitlesSourceList;

      if (subtitles != null && subtitles.isNotEmpty) {
        controller?.setupSubtitleSource(subtitles.first);
      }
    }

    if (event.betterPlayerEventType == BetterPlayerEventType.play) {
      if (changeArguments.showIntro) return;
      if (changeArguments.questionGroupModel != null) {
        controller?.pause();
        return;
      }

      changeArguments = changeArguments.copyWith(isPlaying: true);

      final currentState = state;
      if (currentState is VideoPlayerReady) {
        emit(currentState.copyWith(changes: changeArguments));
      }
    }

    if (event.betterPlayerEventType == BetterPlayerEventType.pause) {
      if (changeArguments.showIntro) return;
      changeArguments = changeArguments.copyWith(isPlaying: false);

      final currentState = state;
      if (currentState is VideoPlayerReady) {
        emit(currentState.copyWith(changes: changeArguments));
      }
    }

    if (event.betterPlayerEventType == BetterPlayerEventType.progress) {
      final position = event.parameters?["progress"] as Duration?;
      var duration = controller?.videoPlayerController?.value.duration;

      if (position == null || duration == null) return;

      if (position > duration) {
        duration = position;
      }

      // ── Seek guard ───────────────────────────────────────
      if (_blockQuestionsUntilSeconds != null) {
        if (position.inSeconds <= _blockQuestionsUntilSeconds!) {
          _blockQuestionsUntilSeconds = null;
        } else {
          final guardShouldClear =
              _pendingSkippedQuestions.isEmpty &&
              changeArguments.questionGroupModel == null;

          changeArguments = changeArguments.copyWith(
            position: position,
            duration: duration,
            clearQuestions: guardShouldClear,
          );

          emit(
            VideoPlayerState.ready(
              controller: controller!,
              changes: changeArguments,
            ),
          );
          return;
        }
      }

      // ── Question logic ───────────────────────────────────
      if (_currentIndexStops < groups.length &&
          position.inSeconds >= groups[_currentIndexStops].stopAt!) {
        pauseForQuestion(position, duration, groups[_currentIndexStops]);
      } else {
        final shouldClearQuestions =
            _pendingSkippedQuestions.isEmpty &&
            changeArguments.questionGroupModel == null;

        changeArguments = changeArguments.copyWith(
          position: position,
          duration: duration,
          clearQuestions: shouldClearQuestions,
        );
      }

      // ── Logo logic (merged, no extra emit) ────────────────

      // final bool shouldShowLogo =
      //     position.inMilliseconds >=
      //         (videoQuestions?.videoMetadata?.watermarkStart ?? 0) &&
      //     position.inMilliseconds <=
      //         duration.inMilliseconds -
      //             (videoQuestions?.videoMetadata?.watermarkEnd ?? 0);

     // changeArguments = changeArguments.copyWith(showLogo: shouldShowLogo);

      // ── SINGLE EMIT ONLY ─────────────────────────────────
      emit(
        VideoPlayerState.ready(
          controller: controller!,
          changes: changeArguments,
        ),
      );
    }
    if(event.betterPlayerEventType==BetterPlayerEventType.finished){
      atTheEnd=true;
      changeArguments = changeArguments.copyWith(
        showControls: true,
      );
      final currentState = state;
      if (currentState is VideoPlayerReady) {
        emit(currentState.copyWith(changes: changeArguments));
      }
    }
  }

  // ================================
  // Intro voice-over
  // ================================

  /// Starts (or resumes) the intro voice-over declared by
  /// `videoMetadata.audioOpusUrl`. Safe to call repeatedly — the source is
  /// only loaded once, and calls arriving after the intro has ended are
  /// ignored. Failures are non-fatal: the intro keeps running silently.
  Future<void> playIntroAudio() async {
    final url = videoData?.videoMetadata?.audioOpusUrl;
    if (url == null || url.isEmpty) return;
    if (!changeArguments.showIntro) return;

    if (_introAudioPlayer != null) {
      await _introAudioPlayer!.play();
      return;
    }
    if (_introAudioLoading) return;
    _introAudioLoading = true;

    try {
      final player = AudioPlayer();
      await player.setUrl(url);
      // The intro may have finished (or the cubit closed) while the source was
      // loading — in that case discard the player instead of starting it.
      if (isClosed || !changeArguments.showIntro) {
        await player.dispose();
        return;
      }
      _introAudioPlayer = player;
      if (changeArguments.isPlaying) {
        await player.play();
      }
    } catch (e) {
      debugPrint("🔊 intro audio failed: $e");
    } finally {
      _introAudioLoading = false;
    }
  }

  Future<void> pauseIntroAudio() async {
    await _introAudioPlayer?.pause();
  }

  /// Stops the voice-over and releases the player. Called when the intro ends
  /// and on dispose.
  Future<void> _stopIntroAudio() async {
    final player = _introAudioPlayer;
    _introAudioPlayer = null;
    if (player == null) return;
    try {
      await player.stop();
      await player.dispose();
    } catch (_) {}
  }

  void onIntroCompleted() {
    _stopIntroAudio();

  //  print("showIntro ${changeArguments.showIntro} and showLogo${changeArguments.showLogo}");
    changeArguments = changeArguments.copyWith(showIntro: false,showLogo: false);
    //print(" then showIntro ${changeArguments.showIntro} and showLogo${changeArguments.showLogo}");


    final currentState = state;
    if (currentState is VideoPlayerReady) {

      emit(currentState.copyWith(changes: changeArguments));
    }

    if (changeArguments.isPlaying) {
      playVideo();
    }
  }

  // ================================
  // Play / Pause
  // ================================
  void shiftPlaying() {
    // During Lottie intro the video is paused — only toggle the isPlaying flag
    // so the overlay's AnimationController can react via BlocListener.
    if (changeArguments.showIntro) {
      final newIsPlaying = !changeArguments.isPlaying;
      changeArguments = changeArguments.copyWith(isPlaying: newIsPlaying);
      if (newIsPlaying) {
        playIntroAudio();
      } else {
        pauseIntroAudio();
      }
      final currentState = state;
      if (currentState is VideoPlayerReady) {
        emit(currentState.copyWith(changes: changeArguments));
      }
      return;
    }

    if (controller?.isPlaying() ?? false) {
      pauseVideo();
    } else {
      playVideo();
    }
  }

  void playVideo() {
    controller?.play();
   // lottieController?.forward();

    changeArguments = changeArguments.copyWith(isPlaying: true);

    final currentState = state;
    if (currentState is VideoPlayerReady) {
      emit(currentState.copyWith(changes: changeArguments));
    }
  }

  void pauseVideo() {
    controller?.pause();
   // lottieController?.stop();
    changeArguments = changeArguments.copyWith(isPlaying: false);

    final currentState = state;
    if (currentState is VideoPlayerReady) {
      emit(currentState.copyWith(changes: changeArguments));
    }
  }

  void pauseForQuestion(
    Duration position,
    Duration duration,
    QuestionGroupModel group,
  ) {
    controller?.pause();

    changeArguments = changeArguments.copyWith(
      isPlaying: false,
      position: position,
      duration: duration,
      questionGroupModel: group,
    );

    final currentState = state;
    if (currentState is VideoPlayerReady) {
      emit(currentState.copyWith(changes: changeArguments));
    }

    _currentIndexStops++;
  }

  // Queue of questions that were skipped when the user sought forward.
  // They are shown one-by-one before playback resumes.
  final List<QuestionGroupModel> _pendingSkippedQuestions = [];

  void continueAfterQuestion() {
    // If there are still skipped questions to show, present the next one
    // instead of resuming playback immediately.
    if (_pendingSkippedQuestions.isNotEmpty) {
      final nextGroup = _pendingSkippedQuestions.removeAt(0);
      changeArguments = changeArguments.copyWith(
        isPlaying: false,
        clearQuestions: false,
        questionGroupModel: nextGroup,
      );
      final currentState = state;
      if (currentState is VideoPlayerReady) {
        emit(currentState.copyWith(changes: changeArguments));
      }
      return;
    }

    changeArguments = changeArguments.copyWith(
      isPlaying: true,
      clearQuestions: true,
    );
    controller?.play();

    final currentState = state;
    if (currentState is VideoPlayerReady) {
      emit(currentState.copyWith(changes: changeArguments));
    }
  }

  /// Called from the seek bar.
  /// • Backward seek  → just delegates to [goToSecond] (existing behaviour).
  /// • Forward seek   → seeks to [target], collects every skipped question
  ///   group, and shows them one-by-one before playback resumes.
  void seekToPosition(Duration target, {bool? hideController}) {
    atTheEnd = false;
    final currentPosition =
        controller?.videoPlayerController?.value.position ??
        changeArguments.position;

    final targetSeconds = target.inSeconds;
    final currentSeconds = currentPosition.inSeconds;

    if (targetSeconds <= currentSeconds) {
      // Backward or same — normal seek, questions fire naturally.
      goToSecond(targetSeconds, hideController: hideController);
      return;
    }

    // ── Forward seek ────────────────────────────────────────────────────────
    // 1. Collect all groups whose stopAt is strictly between current position
    //    and the target (inclusive of target so we don't skip the one exactly
    //    at the target second).
    _pendingSkippedQuestions.clear();
    if (_currentGroups != null) {
      for (final group in _currentGroups!) {
        final stopAt = group.stopAt ?? -1;
        if (stopAt > currentSeconds && stopAt <= targetSeconds) {
          _pendingSkippedQuestions.add(group);
        }
      }
    }

    // 2. Advance the index past all skipped groups so normal progress events
    //    don't re-trigger those questions after the seek.
    if (_currentGroups != null) {
      _currentIndexStops = _stopIndexForPosition(target, _currentGroups!);
    }

    // 3. Seek the player to the target position.
    // NOTE: Do NOT set _blockQuestionsUntilSeconds here — the guard is only
    // needed for backward seeks (where stale progress events arrive at the
    // OLD, higher position). For forward seeks, _currentIndexStops has
    // already been advanced past all skipped groups, so normal progress
    // events won't re-trigger them. Resetting the guard to null is safest.
    _blockQuestionsUntilSeconds = null;

    final hasSkippedQuestions = _pendingSkippedQuestions.isNotEmpty;

    // 4. If there are skipped questions, pause and show the first one.
    //    continueAfterQuestion() will drain the queue before unpausing.
    if (hasSkippedQuestions) {
      controller?.pause();
      final firstGroup = _pendingSkippedQuestions.removeAt(0);
      changeArguments = changeArguments.copyWith(
        isPlaying: false,
        position: target,
        clearQuestions: false,
        questionGroupModel: firstGroup,
      );
    } else {
      // No skipped questions — just resume.
      if(hideController!=null) {
        changeArguments = changeArguments.copyWith(
        isPlaying: true,
        position: target,
        clearQuestions: true,
        showControls: !hideController
      );
      }
      else{
        changeArguments = changeArguments.copyWith(
            isPlaying: true,
            position: target,
            clearQuestions: true,

        );
      }

    }

    controller?.seekTo(target).then((_) {
      if (hasSkippedQuestions) {
        controller?.pause();
      } else {
        controller?.play();
      }
    });

    final currentState = state;
    if (currentState is VideoPlayerReady) {
      emit(currentState.copyWith(changes: changeArguments));
    }
  }

  // void backToTime(int time) {
  //   // Kept for backward compatibility — delegates to backToSecond
  //   backToSecond(time);
  // }

  // ================================
  // Seek / Review
  // ================================
  /// Seeks back to [seconds], re-decrements the stop index so the same
  /// question group fires again naturally when playback reaches that timestamp,
  /// then starts playback and clears the question overlay.
  void goToSecond(int seconds, {bool? hideController}) {
    atTheEnd = false;
    if (_currentGroups != null) {
      _currentIndexStops = _stopIndexForPosition(
        Duration(seconds: seconds),
        _currentGroups!,
      );
    } else {
      if (_currentIndexStops > 0) {
        _currentIndexStops--;
      }
    }

    // Guard: ignore progress events above this second until the seek lands.
    // This prevents stale events (still at the old position >= stopAt) from
    // immediately re-triggering pauseForQuestion before the seek completes.
    _blockQuestionsUntilSeconds = seconds;

    // Clear question overlay and mark as playing.
    changeArguments = changeArguments.copyWith(
      isPlaying: true,
      clearQuestions: true,
      showControls: hideController != null ? !hideController : null,
    );

    final seekPosition = Duration(seconds: seconds);

    controller?.seekTo(seekPosition).then((_) {
      controller?.play();
    });

    final currentState = state;
    if (currentState is VideoPlayerReady) {
      emit(currentState.copyWith(changes: changeArguments));
    }
  }

  void triggerTimerForRemoveControl() {
    _hideControlsTimer?.cancel();

    _hideControlsTimer = Timer(const Duration(seconds: 5), () {
      changeArguments = changeArguments.copyWith(showControls: false);

      final currentState = state;
      if (currentState is VideoPlayerReady) {
        emit(currentState.copyWith(changes: changeArguments));
      }
    });
  }

  void showControl() {
    changeArguments = changeArguments.copyWith(showControls: true);

    final currentState = state;
    if (currentState is VideoPlayerReady) {
      emit(currentState.copyWith(changes: changeArguments));
    }

    triggerTimerForRemoveControl();
  }

  void toggleShowChapters(List<QuestionGroupModel> questionGroups) {
    bool showChapters = !changeArguments.showChapters;

    changeArguments = changeArguments.copyWith(showChapters: showChapters);

    final currentState = state;
    if (currentState is VideoPlayerReady) {
      emit(currentState.copyWith(changes: changeArguments));
    }
  }

  /// Guards against a second switch starting while the first is still tearing
  /// down and rebuilding the controller. Overlapping switches had each one
  /// disposing the controller the other was about to use, which left the
  /// controls wired to a dead player.
  bool _isSwitchingSource = false;

  Future<void> toggleVoiceOnly(
    LearningObjectModel videoArguments,
    List<QuestionGroupModel> questionGroups,
  ) async {
    if (_isSwitchingSource) return;
    _isSwitchingSource = true;
    try {
      // Capture the actual play state BEFORE pausing the old controller.
      final bool wasPlaying =
          controller?.isPlaying() ?? changeArguments.isPlaying;

      bool voiceOnly = !changeArguments.voiceOnly;

      // A position of zero from a controller that is still loading would throw
      // away the real one, so only take it once it is actually initialised.
      final playerPos = controller?.videoPlayerController?.value.initialized == true
          ? controller?.videoPlayerController?.value.position
          : null;
      final currentPos = playerPos ?? changeArguments.position;

      controller?.pause();

      changeArguments = changeArguments.copyWith(
        voiceOnly: voiceOnly,
        // Preserve the play state — don't force-pause.
        isPlaying: wasPlaying,
        position: currentPos,
      );

      await initializeVideo(
        videoArguments,
        questionGroups,
        startPosition: currentPos,
        // If the user was paused, keep it paused after the switch.
        pauseAfterInit: !wasPlaying,
        // Override autoPlay from settings with the actual play state.
        overridePlayState: wasPlaying,
      );
    } finally {
      _isSwitchingSource = false;
    }
  }

  Timer? _userCodeTimer;

  void _triggerUserCodeTimer() {
    _userCodeTimer?.cancel();
    _userCodeTimer = Timer.periodic(
      const Duration(seconds: 10),
      (_) => _moveRandomly(),
    );
  }

  void _moveRandomly() {
    final renderBox =
        overlayKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final videoSize = renderBox.size;

    final rand = Random();

    final maxDx = videoSize.width - 100;
    final maxDy = videoSize.height - 45;

    final dx = rand.nextDouble() * maxDx;
    final dy = rand.nextDouble() * maxDy;

    changeArguments = changeArguments.copyWith(
      userCodePosition: Offset(dx, dy),
    );

    final currentState = state;
    if (currentState is VideoPlayerReady) {
      emit(currentState.copyWith(changes: changeArguments));
    }
  }

  // ================================
  // Dispose Everything
  // ================================

  Future<void> toggleBookmark(String learningObjectId) async {
    final previous = changeArguments.isBookmarked;
    final willBookmark = !previous;

    changeArguments = changeArguments.copyWith(isBookmarked: willBookmark);
    final currentState = state;
    if (currentState is VideoPlayerReady) {
      emit(currentState.copyWith(changes: changeArguments));
    }

    final result = await _lessonContentsRepo.bookmarkItem(learningObjectId);
    bool success = result.when(success: (_) => true, failure: (_) => false);

    if (!success) {
      // rollback
      changeArguments = changeArguments.copyWith(isBookmarked: previous);
      if (state is VideoPlayerReady) {
        emit((state as VideoPlayerReady).copyWith(changes: changeArguments));
      }
    }
  }

  Future<void> disposePlayer() async {
    // Disable wakelock when leaving video screen
    WakelockPlus.disable();
    await _stopIntroAudio();
    _hideControlsTimer?.cancel();
    _hideControlsTimer = null;

    _userCodeTimer?.cancel();
    _userCodeTimer = null;

    _pendingSkippedQuestions.clear();

    if (controller != null) {
      if (_eventListener != null) {
        controller!.removeEventsListener(_eventListener!);
      }

      await controller!.pause();
      controller!.dispose();
      controller = null;
    }

    _eventListener = null;
  }

  @override
  Future<void> close() async {
    await disposePlayer();
    //lottieController?.dispose();
    return super.close();
  }

  // Cancellation token: only the most-recently requested index is applied.
  int? _targetAudioTrackIndex;

  void selectTrack(int index) {
    _targetAudioTrackIndex = index;

    changeArguments = changeArguments.copyWith(selectedTrackIndex: index);
    final currentState = state;
    if (currentState is VideoPlayerReady) {
      emit(currentState.copyWith(changes: changeArguments));
    }

    _applyAudioTrack(index);
  }

  /// Sequenced audio-track switch that avoids the decoder buffer-ownership
  /// race condition seen after 2+ consecutive switches:
  ///
  ///  1. Pause  – lets the decoder drain any in-flight buffers.
  ///  2. 350 ms delay – ensures the old decoder is fully idle.
  ///  3. setAudioTrack – queues the new track in ExoPlayer's selector.
  ///  4. seekTo(currentPos) – forces ExoPlayer to reload the HLS segment
  ///     and allocate a fresh decoder for the new audio rendition.
  ///  5. setAudioTrack again – re-applies after the seek (ExoPlayer can
  ///     reset the track selector override during a seek-induced re-prepare).
  ///  6. play() – resumes if the player was playing before.
  ///
  /// The [_targetAudioTrackIndex] cancellation token ensures that rapid
  /// successive calls only execute the last requested switch.
  void _applyAudioTrack(int requestedIndex) async {
    if (controller == null || tracks == null) return;
    if (requestedIndex < 0 || requestedIndex >= tracks!.length) return;

    final track = tracks![requestedIndex];
    final currentPos =
        controller!.videoPlayerController?.value.position ?? Duration.zero;
    final wasPlaying = controller!.isPlaying() ?? false;

    // Step 1 – pause so the decoder drains its buffer queue.
    controller!.pause();

    // Step 2 – wait for the decoder to become fully idle.
    await Future.delayed(const Duration(milliseconds: 350));

    // Cancellation check: a newer selectTrack call supersedes this one.
    if (controller == null || _targetAudioTrackIndex != requestedIndex) return;

    // Step 3 – tell ExoPlayer which audio rendition to use.
    controller!.setAudioTrack(track);

    // Small gap before the seek so ExoPlayer can register the override.
    await Future.delayed(const Duration(milliseconds: 150));
    if (controller == null || _targetAudioTrackIndex != requestedIndex) return;

    // Step 4 – seek to the saved position; this forces ExoPlayer to re-fetch
    // the HLS segment and create a fresh decoder for the selected track.
    await controller!.seekTo(currentPos);

    // Step 5 – re-apply the track selection (ExoPlayer may have reset it
    // during the seek's internal re-prepare cycle).
    if (controller == null || _targetAudioTrackIndex != requestedIndex) return;
    controller!.setAudioTrack(track);

    // Step 6 – resume playback if the player was playing.
    await Future.delayed(const Duration(milliseconds: 100));
    if (controller == null || _targetAudioTrackIndex != requestedIndex) return;
    if (wasPlaying) controller!.play();

    debugPrint(
      "\u{1F3A7} Audio track applied: ${track.label} (index $requestedIndex)",
    );
  }
}
