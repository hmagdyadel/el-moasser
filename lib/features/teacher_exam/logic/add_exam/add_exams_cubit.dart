import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';

import '../../data/model/send_exam_args.dart';
import '../../data/repo/exams_repo.dart';
import 'add_exams_state.dart';

class AddExamCubit extends Cubit<AddExamStates> {
  final ExamsRepo _repo;

  AddExamCubit(this._repo) : super(AddExamStates.initial());

  void createExam({required SendExamArgs args}) async {
    emit(const AddExamStates.loading());

    try {
      //print(args.toJson());
      final response = await _repo.createExam(args);
      response.when(
        success: (data) {
          emit(AddExamStates.success(data));
        },
        failure: (error) {
          emit(AddExamStates.error(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(AddExamStates.error(message: e.toString()));
    }
  }

  /// Edit an existing quiz (used by the send sheet in edit mode), mirroring the
  /// homework cubit that handles both create and edit.
  void updateQuiz({
    required String quizId,
    required Map<String, dynamic> body,
  }) async {
    emit(const AddExamStates.loading());

    try {
      final response = await _repo.updateQuiz(quizId, body);
      response.when(
        success: (data) {
          emit(AddExamStates.success(data));
        },
        failure: (error) {
          emit(AddExamStates.error(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(AddExamStates.error(message: e.toString()));
    }
  }

  List<String>soringOptions=[
    'custom_order',
    'random_order_per_student',
  ];
  String? selectedKeyForSorting;
  void setSelectedKeyForSorting(String key){
    selectedKeyForSorting=key;
    emit(AddExamStates.loaded(selectedKeyForSorting));

  }





}
