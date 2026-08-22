import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../model/system_response.dart';

class SystemsRepo extends BaseRepository {
  final ApiService _apiService;

  SystemsRepo(this._apiService);

  Future<ApiResult<List<SystemsModel>>> getSystems() async {
    return safeApiCall(() => _apiService.getSystems("secondary_system"));
  }
}
