import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../models/faqs_response.dart';

class TechnicalSupportAndComplaintsRepo extends BaseRepository {
  final ApiService _apiService;

  TechnicalSupportAndComplaintsRepo(this._apiService);

  Future<ApiResult<List<FaqsResponse>>> getFaqs() async {
    return await safeApiCall(() => _apiService.getFaqs());
  }
}
