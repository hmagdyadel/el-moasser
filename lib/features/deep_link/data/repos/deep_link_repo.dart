import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';

import '../../../lesson_contents/data/models/lesson_contents_response.dart';
import '../../../../core/networking/safe_call.dart';

class DeepLinkRepo extends BaseRepository {
  final ApiService _apiService;

  DeepLinkRepo(this._apiService);



  Future<ApiResult<List<LearningObjectModel>?>> getQrCodeObject(String code) async {
    return safeApiCall(() => _apiService.getQrCodeObject(code));
  }
}
