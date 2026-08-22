import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/model/quiz_tracker_model.dart';

part 'quiz_tracker_state.freezed.dart';

@Freezed()
class QuizTrackerState with _$QuizTrackerState {
  const factory QuizTrackerState.initial() = InitialQuizTracker;
  const factory QuizTrackerState.loading() = LoadingQuizTracker;
  const factory QuizTrackerState.success(List<QuizTrackerItem> students) = SuccessQuizTracker;
  const factory QuizTrackerState.error({required String message}) = ErrorQuizTracker;
}
