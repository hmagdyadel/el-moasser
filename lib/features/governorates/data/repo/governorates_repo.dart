
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../model/governorates_response.dart';

class GovernoratesRepo extends BaseRepository {
  final ApiService _apiService;

  GovernoratesRepo(this._apiService);


  Future<ApiResult<List<GovernoratesModel>>> getGovernorates() async {
    return safeApiCall(() => _apiService.getGovernorates("governorate"));
  }


}
