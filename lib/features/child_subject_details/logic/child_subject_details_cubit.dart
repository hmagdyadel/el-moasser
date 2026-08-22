import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/networking/api_result.dart';
import '../repo/child_subject_details_repo.dart';
import 'child_subject_details_states.dart';

class ChildSubjectDetailsCubit extends Cubit<ChildSubjectDetailsStates> {
  final ChildSubjectDetailsRepo _repo;

  ChildSubjectDetailsCubit(this._repo)
      : super(const ChildSubjectDetailsStates.initial());

  Future<void> getProgressChart({required String subjectId}) async {
    try {
      emit(const ChildSubjectDetailsStates.loading());

      final response = await _repo.getProgressChart(subjectId);

      response.when(
        success: (data) {
          final allData = data ?? [];
          final chartData = (allData.length > 8
              ? allData.sublist(0, 8)
              : allData)
              .map((p) => p.toChartModel())
              .toList();

          if (chartData.isEmpty) {
            emit(const ChildSubjectDetailsStates.emptyInput());
          } else {
            emit(ChildSubjectDetailsStates.success(chartData));
          }
        },
        failure: (error) {
          emit(ChildSubjectDetailsStates.error(message: error.toString()));
        },
      );
    } catch (e) {
      emit(ChildSubjectDetailsStates.error(message: e.toString()));
    }
  }
}