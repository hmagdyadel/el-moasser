import 'package:freezed_annotation/freezed_annotation.dart';

part 'teacher_questions_state.freezed.dart';

@Freezed()
class TeacherQuestionsState<T> with _$TeacherQuestionsState<T> {
  const factory TeacherQuestionsState.initial() = InitialTeacherQuestions;
  const factory TeacherQuestionsState.loading() = LoadingTeacherQuestions;
  const factory TeacherQuestionsState.empty() = EmptyTeacherQuestions;
  const factory TeacherQuestionsState.success(T data) = SuccessTeacherQuestions<T>;
  const factory TeacherQuestionsState.error({required String message}) = ErrorTeacherQuestions;
}



