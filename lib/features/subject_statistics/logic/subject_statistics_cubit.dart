import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/networking/api_result.dart';
import '../data/models/subject_statistics_model.dart';
import '../data/repos/subject_statistics_repos.dart';
import 'subject_statistics_states.dart';

class SubjectStatisticsCubit extends Cubit<SubjectStatisticsStates> {
  final SubjectStatisticsRepos _sliderRepo;

  SubjectStatisticsCubit(this._sliderRepo)
    : super(SubjectStatisticsStates.initial());

  SubjectStatisticsModel? subjectStatisticsModel;

  Future<void> getSubjectStatistics(String subjectId) async {
    subjectStatisticsModel = null;
    emit(const SubjectStatisticsStates.loading());

    try {
      final response = await _sliderRepo.getSubjectStatistics(
        subjectId: subjectId,
      );
      response.when(
        success: (response) {
          subjectStatisticsModel = response;

          emit(SubjectStatisticsStates.success(response));
        },
        failure: (error) {
          emit(
            SubjectStatisticsStates.error(message: error.errorMessage ?? ""),
          );
        },
      );
    } catch (e) {
      emit(SubjectStatisticsStates.error(message: e.toString()));
    }
  }
}
