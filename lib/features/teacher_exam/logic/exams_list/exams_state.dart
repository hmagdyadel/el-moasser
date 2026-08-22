import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/model/exam_details_response.dart';

part 'exams_state.freezed.dart';

@Freezed()
class ExamsStates<T> with _$ExamsStates<T> {
  const factory ExamsStates.initial() = InitialExams;
  const factory ExamsStates.loading() = LoadingExams;
  const factory ExamsStates.loaded() = LoadedExams;
  const factory ExamsStates.success(T data) = SuccessExams<T>;
  const factory ExamsStates.createSuccess() = CreateSuccessExams;
  const factory ExamsStates.detailsLoading() = DetailsLoadingExams;
  const factory ExamsStates.detailsLoaded(ExamDetailsModel details) =
      DetailsLoadedExams;
  const factory ExamsStates.error({required String message}) = ErrorExams;
}
