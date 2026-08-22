import 'package:freezed_annotation/freezed_annotation.dart';

part 'bookmarks_states.freezed.dart';

@Freezed()
class BookmarksStates<T> with _$BookmarksStates<T> {
  const factory BookmarksStates.initial() = Initial;

  const factory BookmarksStates.loading() = Loading;

  const factory BookmarksStates.loaded() = Loaded;

  const factory BookmarksStates.emptyInput() = EmptyInput;

  const factory BookmarksStates.success(T data)  = Success<T>;

  const factory BookmarksStates.error({required String message}) = Error;

  const factory BookmarksStates.bookmarkUpdated({
    @Default(0) int timestamp,
  }) = BookmarkUpdated;

  const factory BookmarksStates.loLoading(String id) = LoLoading;
  const factory BookmarksStates.loError(String id) = LoError;
  const factory BookmarksStates.emptySearch() = EmptySearch;
}
