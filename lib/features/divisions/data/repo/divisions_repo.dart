import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../model/divisions_response.dart';

class DivisionsRepo extends BaseRepository {
  final ApiService _apiService;

  DivisionsRepo(this._apiService);

  Future<ApiResult<List<DivisionsModel>>> getDivisions() async {
    return safeApiCall(() => _apiService.getDivisions("division"));
  }
}
