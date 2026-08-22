import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../models/change_password_request.dart';

class SettingsRepo extends BaseRepository {
  final ApiService _apiService;

  SettingsRepo(this._apiService);

  Future<ApiResult<void>> deleteAccount(String password) async {
    return safeApiCall(() => _apiService.deleteAccount({"password": password}));
  }

  Future<ApiResult<void>> changePassword(ChangePasswordRequest request) async {
    return safeApiCall(() => _apiService.changePassword(request));
  }
}
