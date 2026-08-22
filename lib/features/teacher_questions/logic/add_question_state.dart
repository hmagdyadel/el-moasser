import 'package:freezed_annotation/freezed_annotation.dart';

import '../data/models/teacher_question_model.dart';

part 'add_question_state.freezed.dart';

@freezed
class AddQuestionState<T> with _$AddQuestionState {
  const factory AddQuestionState.initial() = InitialAddQuestionState;

  const factory AddQuestionState.loading() = LoadingAddQuestionState;
  const factory AddQuestionState.success(T data) = SuccessAddQuestionState<T>;

  const factory AddQuestionState.choicesChanged(
      List<ChoiceModel> choices,
      ) = ChoicesChangedAddQuestionState;

  const factory AddQuestionState.error({
    required String message,
  }) = ErrorAddQuestionState;
}



