import '../../../../../../core/networking/api_result.dart';
import '../../../../../../core/networking/api_service.dart';
import '../../../../../../core/networking/safe_call.dart';
import '../models/subject_statistics_model.dart';

class SubjectStatisticsRepos extends BaseRepository {
  final ApiService _apiService;

  SubjectStatisticsRepos(this._apiService);

  Future<ApiResult<SubjectStatisticsModel>> getSubjectStatistics({
    required String subjectId,
  }) async {
    return await safeApiCall(() => _apiService.getSubjectStatistics(subjectId));
  }
}
