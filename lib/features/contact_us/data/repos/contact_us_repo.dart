import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../models/contact_us_response.dart';

class ContactUsRepo extends BaseRepository {
  final ApiService _apiService;

  ContactUsRepo(this._apiService);

  Future<ApiResult<ContactUsResponse>> getContactUs() async {
    return await safeApiCall(() => _apiService.getContactUs());
  }
}
