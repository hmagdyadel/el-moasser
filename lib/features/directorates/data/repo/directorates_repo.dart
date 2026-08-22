
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../model/directorates_response.dart';

class DirectoratesRepo extends BaseRepository {
  final ApiService _apiService;

  DirectoratesRepo(this._apiService);

  Future<ApiResult<List<DirectoratesModel>>> getGovernorates(String parentId) async {
    return safeApiCall(() => _apiService.getDirectorates("directorate",parentId));
  }
}
