
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../model/schools_response.dart';

class SchoolsRepo extends BaseRepository {
  final ApiService _apiService;

  SchoolsRepo(this._apiService);
  Future<ApiResult<List<SchoolsModel>>> getSchools(String parentId) async {
    return safeApiCall(() => _apiService.getSchools("school",parentId));
  }

}
