
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart'  ;
import '../../../core/networking/api_result.dart';
import 'avatar_assets_response.dart';

class AvatarRepo extends BaseRepository{
  final ApiService _apiService;

  AvatarRepo(this._apiService);


  Future<ApiResult<AvatarAssetsModel>> getAvatarAssets() async {
    return safeApiCall(() => _apiService.getAvatarAssets());
  }
}