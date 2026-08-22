import 'package:el_moasser_app/core/models/success_response.dart';
import 'package:el_moasser_app/features/teacher_questions/data/repos/teacher_questions_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/string_constants.dart';
import '../../../core/networking/api_result.dart';
import '../data/models/teacher_question_model.dart';
import 'add_question_state.dart';

class AddQuestionCubit extends Cubit<AddQuestionState> {
  final TeacherQuestionsRepo _repo;

  AddQuestionCubit(this._repo) : super(AddQuestionState.initial());

  List<ChoiceModel> choicesList = [];

  /// Tracks whether answers have been modified after loading the question
  bool _answersChanged = false;

  bool get answersChanged => _answersChanged;

  /// Loads choices from an existing question (for editing) without marking them as changed
  void loadChoicesFromQuestion(List<ChoiceModel> choices) {
    choicesList = List.of(choices);
    _answersChanged = false;
    emit(AddQuestionState.choicesChanged(List.of(choicesList)));
  }

  void addChoice(ChoiceModel choice) {
    if (choicesList.length < 4) {
      choicesList.add(choice);
      _answersChanged = true;
      emit(AddQuestionState.choicesChanged(List.of(choicesList)));
    }
  }

  void toggleChoice(int index) {
    var oldChoice = choicesList[index];
    choicesList[index] = ChoiceModel(
      id: oldChoice.id,
      answer: oldChoice.answer,
      isCorrect: !oldChoice.isCorrect,
      sortOrder: oldChoice.sortOrder,
    );
    _answersChanged = true;
    emit(AddQuestionState.choicesChanged(List.of(choicesList)));
  }

  void createQuestion({required String head, required String body, required int duration, int? degree,}) async {
    emit(const AddQuestionState.loading());
    try {
      final Map<String, dynamic> json = {
        "head": head,
        "body": body,
        "duration": duration,
        // Optional — left out entirely when the teacher gives no degree, so the
        // backend applies its own default rather than reading a literal 0.
        "degree": ?degree,
        "questionTypeId": choicesList.where((ch) => ch.isCorrect).toList().length > 1 ? multipleSelectTypeId : multipleChoiceTypeId,
        "answerHint": 'answerHint',
        "keywords": 'keywords',
        "level": levelIOfDifficulty,
        "answers": choicesList.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;

          return {
            "body": item.answer,
            "isCorrect": item.isCorrect,
            "sortOrder": index,
          };
        }).toList(),
      };
      final response = await _repo.createQuestion(json);
      response.when(
        success: (data) {
          emit(AddQuestionState.success(data));
        },
        failure: (error) {
          emit(AddQuestionState.error(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(AddQuestionState.error(message: e.toString()));
    }
  }

  void updateQuestion({required String id, required String head, required String body, required int duration, int? degree}) async {
    emit(const AddQuestionState.loading());

    try {
      // 1. Update question data (without answers)
      final Map<String, dynamic> questionJson = {
        "head": head,
        "body": body,
        "duration": duration,
        "degree": ?degree,
        "questionTypeId": choicesList.where((ch) => ch.isCorrect).toList().length > 1 ? multipleSelectTypeId : multipleChoiceTypeId,
        "answerHint": 'answerHint',
        "keywords": 'keywords',
        "level": levelIOfDifficulty,
      };
      final questionResponse = await _repo.updateQuestion(id, questionJson);

      ApiResult<SuccessResponse>? answersResponse;

      // 2. If answers changed or have choices, update answers via the separate answers API
      if (_answersChanged && choicesList.isNotEmpty) {
        final answersData = choicesList.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;

          return {
            "body": item.answer,
            "isCorrect": item.isCorrect,
            "sortOrder": index,
          };
        }).toList();

        answersResponse = await _repo.updateQuestionAnswers(id, answersData);
      }

      // Evaluate results
      final bool questionSuccess = questionResponse.when(
        success: (_) => true,
        failure: (_) => false,
      );

      final bool answersSuccess = _answersChanged && choicesList.isNotEmpty
          ? answersResponse?.when(
              success: (_) => true,
              failure: (_) => false,
            ) ?? false
          : true;

      if (questionSuccess && answersSuccess) {
        _answersChanged = false;
        // Return success from question response (both succeeded)
        questionResponse.when(
          success: (data) => emit(AddQuestionState.success(data)),
          failure: (_) {},
        );
      } else {
        // Determine which error to show
        String errorMsg = "";
        questionResponse.when(
          success: (_) {},
          failure: (error) => errorMsg = error.errorMessage ?? "",
        );
        if (errorMsg.isEmpty && answersResponse != null) {
          answersResponse.when(
            success: (_) {},
            failure: (error) => errorMsg = error.errorMessage ?? "",
          );
        }
        emit(AddQuestionState.error(message: errorMsg));
      }
    } catch (e) {
      emit(AddQuestionState.error(message: e.toString()));
    }
  }

  void deleteQuestion({required String id}) async {
    emit(const AddQuestionState.loading());

    try {
      final response = await _repo.deleteQuestion(id);
      response.when(
        success: (data) {
          emit(AddQuestionState.success(data));
        },
        failure: (error) {
          emit(AddQuestionState.error(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(AddQuestionState.error(message: e.toString()));
    }
  }
}