import 'package:better_player_plus/better_player_plus.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../data/models/change_arguments.dart';

part 'video_player_states.freezed.dart';

@Freezed()
class VideoPlayerState with _$VideoPlayerState {
  const factory VideoPlayerState.initial() = VideoPlayerInitial;

  const factory VideoPlayerState.loading() = VideoPlayerLoading;

  const factory VideoPlayerState.ready({
    required BetterPlayerController controller,
    required ChangeArguments changes,
  }) = VideoPlayerReady;

  const factory VideoPlayerState.error({
    required String message,
  }) = VideoPlayerError;
}
