import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/networking/api_result.dart';
import '../data/model/course_ranking_model.dart';
import '../data/repo/course_ranking_repo.dart';
import 'course_ranking_states.dart';

class CourseRankingCubit extends Cubit<CourseRankingStates> {
  final CourseRankingRepo _courseRankingRepo;

  CourseRankingCubit(this._courseRankingRepo) : super(const CourseRankingStates.initial());

  CourseRankingResponse? weekRanking;
  CourseRankingResponse? monthRanking;
  CourseRankingResponse? durationRanking;

  Future<void> getCourseRanking({required String courseId, required String period, bool useMock = false, bool isStudent = false}) async {
    emit(const CourseRankingStates.loading());
    final result = await _courseRankingRepo.getCourseRanking(courseId: courseId, period: period, useMock: useMock, isStudent: isStudent);

    result.when(
      success: (data) {
        if (period == "week") {
          weekRanking = data;
        } else if (period == "month") {
          monthRanking = data;
        } else if (period == "course") {
          durationRanking = data;
        }
        emit(CourseRankingStates.success(data));
      },
      failure: (error) {
        emit(CourseRankingStates.error(message: error.errorMessage ?? 'حدث خطأ ما'));
      },
    );
  }
}
