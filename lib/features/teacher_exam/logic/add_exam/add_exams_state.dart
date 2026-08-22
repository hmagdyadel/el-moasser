import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_exams_state.freezed.dart';

@Freezed()
class AddExamStates<T> with _$AddExamStates<T> {
  const factory AddExamStates.initial() = InitialAddExams;
  const factory AddExamStates.loading() = LoadingAddExams;
  const factory AddExamStates.loaded(T data) = LoadedAddExams<T>;
  const factory AddExamStates.success(T data) = SuccessAddExams<T>;
  const factory AddExamStates.error({required String message}) = ErrorAddExams;
}
