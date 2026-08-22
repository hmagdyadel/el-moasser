import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/networking/api_result.dart';
import '../../course_student_details/data/models/student_interaction_model.dart';
import '../../course_student_details/data/models/weekly_stats_model.dart';
import '../repo/child_subject_details_repo.dart';
import 'child_subject_details_states.dart';

/// Drives the "my class" tab: the weekly-stats chart + recent interactions for
/// the active child's subject. Kept separate from [ChildSubjectDetailsCubit]
/// (used by the statistics tab) so their states don't collide.
class ChildSubjectClassCubit extends Cubit<ChildSubjectDetailsStates> {
  final ChildSubjectDetailsRepo _repo;

  ChildSubjectClassCubit(this._repo)
      : super(const ChildSubjectDetailsStates.initial());

  WeeklyStatsModel? weeklyStatsModel;
  List<StudentInteractionModel> studentInteraction = [];
  String chartType = 'interaction';

  /// Loads both the weekly-stats chart and the recent interactions in parallel.
  Future<void> fetchSubjectData(String subjectId) async {
    emit(const ChildSubjectDetailsStates.loading());
    weeklyStatsModel = null;
    studentInteraction = [];

    final statsFuture =
        _repo.getChildSubjectWeeklyStats(subjectId: subjectId, chartType: chartType);
    final interactionsFuture = _repo.getChildSubjectInteractions(subjectId: subjectId);

    final statsResponse = await statsFuture;
    final interactionsResponse = await interactionsFuture;

    bool hasError = false;
    String errorMessage = 'Unknown Error';

    statsResponse.when(
      success: (data) => weeklyStatsModel = data,
      failure: (error) {
        hasError = true;
        errorMessage = error.errorMessage ?? errorMessage;
      },
    );

    interactionsResponse.when(
      success: (data) => studentInteraction = data?.items ?? [],
      failure: (error) {
        hasError = true;
        errorMessage = error.errorMessage ?? errorMessage;
      },
    );

    if (isClosed) return;
    if (hasError) {
      emit(ChildSubjectDetailsStates.error(message: errorMessage));
    } else {
      emit(const ChildSubjectDetailsStates.success(null));
    }
  }

  /// Re-fetches only the chart when the user toggles interaction/grades.
  Future<void> changeChart({required String subjectId, required String chart}) async {
    chartType = chart;
    emit(const ChildSubjectDetailsStates.loading());

    final response =
        await _repo.getChildSubjectWeeklyStats(subjectId: subjectId, chartType: chart);
    if (isClosed) return;
    response.when(
      success: (data) {
        weeklyStatsModel = data;
        emit(const ChildSubjectDetailsStates.success(null));
      },
      failure: (error) {
        emit(ChildSubjectDetailsStates.error(message: error.errorMessage ?? 'Unknown Error'));
      },
    );
  }
}
