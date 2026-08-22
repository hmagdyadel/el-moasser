import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../models/rate_item_request.dart';

class ShareRateItemRepo extends BaseRepository {
  final ApiService _apiService;

  ShareRateItemRepo(this._apiService);

  Future<ApiResult<void>> rateItem(
    String itemId,
    RateItemRequest rateItemRequest,
  ) async {
    return safeApiCall(
      () => _apiService.rateItem(itemId,rateItemRequest),
    );
  }
}
