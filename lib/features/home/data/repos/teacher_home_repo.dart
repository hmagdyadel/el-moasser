import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../models/teacher_home_stats_model.dart';

class TeacherHomeRepo extends BaseRepository {
  final ApiService _apiService;

  TeacherHomeRepo(this._apiService);

  Future<ApiResult<TeacherHomeStatsModel>> getTeacherHomeStatistics() async {
    final result = await safeApiCall(() => _apiService.getTeacherHomeStatistics());
    return result.when(
      success: (data) {
        return ApiResult.success(data: data ?? TeacherHomeStatsModel());
      },
      failure: (error) {
        return ApiResult.failure(error);
      },
    );
  }
}
