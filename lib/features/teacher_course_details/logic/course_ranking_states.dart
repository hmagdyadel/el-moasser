import 'package:freezed_annotation/freezed_annotation.dart';

part 'course_ranking_states.freezed.dart';

@Freezed()
class CourseRankingStates<T> with _$CourseRankingStates<T> {
  const factory CourseRankingStates.initial() = InitialCourseRanking;
  const factory CourseRankingStates.loading() = LoadingCourseRanking;
  const factory CourseRankingStates.loaded() = LoadedCourseRanking;
  const factory CourseRankingStates.empty() = EmptyCourseRanking;
  const factory CourseRankingStates.success(T data) = SuccessCourseRanking<T>;
  const factory CourseRankingStates.error({required String message}) = ErrorCourseRanking;
}
