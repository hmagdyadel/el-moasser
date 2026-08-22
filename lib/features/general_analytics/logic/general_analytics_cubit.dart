import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/networking/api_result.dart';
import '../../lesson_contents/data/models/lesson_contents_response.dart';
import '../data/models/general_analytics_response.dart';
import '../data/repos/general_analytics_repo.dart';
import 'general_analytics_states.dart';

class GeneralAnalyticsCubit extends Cubit<GeneralAnalyticsStates> {
  final GeneralAnalyticsRepo _repo;

  GeneralAnalyticsCubit(this._repo)
    : super(const GeneralAnalyticsStates.initial());

  GeneralAnalyticsResponse? subjectList;
  List<LearningObjectModel>? lastActivitiesList;

  Future<void> getGeneralStatistics({int? termKey}) async {
    emit(const GeneralAnalyticsStates.loading());

    try {
      final response = await _repo.getGeneralStatistics(termKey: termKey);

      response.when(
        success: (data) {
          subjectList = data;
          if(subjectList?.subjects?.isNotEmpty??false) {
            emit(GeneralAnalyticsStates.success(data));
          }
          else{
            emit(GeneralAnalyticsStates.emptySubject());
          }
        },
        failure: (error) {
          emit(GeneralAnalyticsStates.error(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(GeneralAnalyticsStates.error(message: e.toString()));
    }
  }

  /// Fetches the full learning object by id for complete navigation args.
  /// Intentionally does NOT emit — must not disturb the analytics/list state.
  Future<LearningObjectModel?> getLoData(String id) async {
    final result = await _repo.getLoData(id);
    return result.when(
      success: (data) => data,
      failure: (_) => null,
    );
  }

  Future<void> getLastActivities() async {
    emit(const GeneralAnalyticsStates.loadingLastActivities());

    try {
      final response = await _repo.getLastActivities();

      response.when(
        success: (data) {
          lastActivitiesList = data;
          emit(GeneralAnalyticsStates.successLastActivities(data));
        },
        failure: (error) {
          emit(
            GeneralAnalyticsStates.errorLastActivities(
              message: error.errorMessage ?? "",
            ),
          );
        },
      );
    } catch (e) {
      emit(GeneralAnalyticsStates.errorLastActivities(message: e.toString()));
    }
  }
}
