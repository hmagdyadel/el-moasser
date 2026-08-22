import 'package:el_moasser_app/core/networking/api_result.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/model/quiz_tracker_model.dart';
import '../../data/repo/exams_repo.dart';
import 'quiz_tracker_state.dart';

class QuizTrackerCubit extends Cubit<QuizTrackerState> {
  final ExamsRepo _examsRepo;

  QuizTrackerCubit(this._examsRepo) : super(const QuizTrackerState.initial());

  List<QuizTrackerItem> students = [];
  QuizTrackerResponse? tracker;

  Future<void> getQuizTracker(String courseQuizId) async {
    emit(const QuizTrackerState.loading());

    final result = await _examsRepo.getQuizTracker(courseQuizId);

    result.when(
      success: (data) {
        tracker = data;
        students = data?.students ?? [];
        if (!isClosed) emit(QuizTrackerState.success(students));
      },
      failure: (error) {
        if (!isClosed) {
          emit(QuizTrackerState.error(
            message: error.errorMessage ?? 'حدث خطأ ما',
          ));
        }
      },
    );
  }
}
