import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../../course_student_details/data/models/student_interaction_model.dart';
import '../../course_student_details/data/models/weekly_stats_model.dart';
import '../data/progress_chart_response.dart';

class ChildSubjectDetailsRepo extends BaseRepository {
  final ApiService _apiService;

  ChildSubjectDetailsRepo(this._apiService);

  Future<ApiResult<List<ProgressChartPeriod>>> getProgressChart(String subjectId) async {
    return safeApiCall(() => _apiService.getProgressChart(subjectId));
  }

  Future<ApiResult<WeeklyStatsModel>> getChildSubjectWeeklyStats({
    required String subjectId,
    required String chartType,
  }) async {
    return safeApiCall(() => _apiService.getChildSubjectWeeklyStats(subjectId, chartType));
  }

  Future<ApiResult<StudentInteractionsResponse>> getChildSubjectInteractions({
    required String subjectId,
  }) async {
    return safeApiCall(() => _apiService.getChildSubjectInteractions(subjectId));
  }
}
