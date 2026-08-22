import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../lesson_contents/data/models/lesson_contents_response.dart';

part 'los_library_state.freezed.dart';

@freezed
class LosLibraryState with _$LosLibraryState {
  const factory LosLibraryState.initial() = _Initial;
  const factory LosLibraryState.loading() = _Loading;
  const factory LosLibraryState.success({
    @Default([]) List<LearningObjectModel> items,
    @Default(0) int totalCount,
    @Default([]) List<LosType> types,
    @Default(false) bool hasReachedMax,
    @Default(false) bool isPaginating,
  }) = _Success;
  const factory LosLibraryState.failure(String error) = _Failure;
}
