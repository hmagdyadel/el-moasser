import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../../../lesson_contents/data/models/lesson_contents_response.dart';
import '../models/general_analytics_response.dart';

class GeneralAnalyticsRepo extends BaseRepository {
  final ApiService _apiService;

  GeneralAnalyticsRepo(this._apiService);

  Future<ApiResult<GeneralAnalyticsResponse>> getGeneralStatistics({
    int? termKey,
  })  {
    return  safeApiCall(() => _apiService.getGeneralStatistics(termKey));
  }

  Future<ApiResult<List<LearningObjectModel>>> getLastActivities()  {
    return safeApiCall(() => _apiService.getLastActivities());
  }

  /// Full learning object by id — fetched before navigation so the player gets
  /// complete data that the recent-activities list payload may omit.
  Future<ApiResult<LearningObjectModel>> getLoData(String id) {
    return safeApiCall(() => _apiService.getLoData(id));
  }
}
