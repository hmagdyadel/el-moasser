import 'question_model.dart';

class UserQuestionAnswer {
  final List<AnswerModel> selectedAnswers;
  final bool isCorrect;

  UserQuestionAnswer({
    required this.selectedAnswers,
    required this.isCorrect,
  });

  UserQuestionAnswer copyWith({
    List<AnswerModel>? selectedAnswers,
    bool? isCorrect,
  }) {
    return UserQuestionAnswer(
      selectedAnswers: selectedAnswers ?? this.selectedAnswers,
      isCorrect: isCorrect ?? this.isCorrect,
    );
  }
}