import 'package:freezed_annotation/freezed_annotation.dart';


part 'lesson_contents_states.freezed.dart';

@Freezed()
class LessonContentsStates<T> with _$LessonContentsStates<T> {
  const factory LessonContentsStates.initial() = Initial;

  const factory LessonContentsStates.loading() = Loading;

  const factory LessonContentsStates.loaded() = Loaded;

  const factory LessonContentsStates.emptyInput() = EmptyInput;

  const factory LessonContentsStates.success(T data) = Success<T>;

  const factory LessonContentsStates.error({required String message}) = Error;


  const factory LessonContentsStates.loadingBookmark() = LoadingBookmark;
  const factory LessonContentsStates.successBookmark() = SuccessBookmark;
  const factory LessonContentsStates.errorBookmark({required String message}) = ErrorBookmark;
  // const factory LessonContentsStates.bookmarkUpdated({
  //   @Default(0) int timestamp, // Add timestamp to force rebuild
  // }) = BookmarkUpdated;
  //
  // // New states for video player
  // const factory LessonContentsStates.videoInitialized({
  //   required BetterPlayerController controller,
  //   required List<int> steps,
  //   required Duration videoDuration,
  //   required bool isControlVisible,
  // }) = VideoInitialized;
}
