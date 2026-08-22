import 'package:freezed_annotation/freezed_annotation.dart';
part 'quiz_states.freezed.dart';
@Freezed()
class QuizStates<T> with _$QuizStates<T>{
  const factory QuizStates.initialQuiz()=InitialQuiz;
  const factory QuizStates.loadingQuiz()=LoadingQuiz;
  const factory QuizStates.emptyQuizzes()=EmptyQuizzes;
  const factory QuizStates.successQuiz([T? data]) = SuccessQuiz<T>;
  const factory QuizStates.successSubmitted([T? data]) = SuccessSubmitted<T>;
  const factory QuizStates.errorQuiz({required String message})=ErrorQuiz;
}