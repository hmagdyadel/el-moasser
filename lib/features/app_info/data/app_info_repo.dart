import '../../../core/networking/api_result.dart';
import '../../../core/networking/api_service.dart';
import '../../../core/networking/safe_call.dart';
import 'app_info_response.dart';

class AppInfoRepo extends BaseRepository {
  final ApiService _apiService;

  AppInfoRepo(this._apiService);

  Future<ApiResult<List<AppInfoModel>>> getAppInfo({bool useMock = false}) async {
    if (useMock) {
      return _getMockData();
    }
    return safeApiCall(() => _apiService.getAppInfo("init"));
  }

  Future<ApiResult<List<AppInfoModel>>> _getMockData() async {
    final mockJson = {
      "value": [
        {
          "id": "bf8fb7cc-1645-4168-97ae-9c3e4fca0375",
          "code": "app_config",
          "descriptions": {"en": "Application Configuration", "ar": "إعدادات التطبيق"},
          "parentId": null,
          "metadata": {
            "appStatus": true,
            "appVersion": "2.0.0",
            "majorUpdate": false,
            "appUpdate": false,
            "forceLogout": false,
            "offer": null,
            "userBan": false,
            "isVerified": true,
          },
          "active": true,
        },
      ],
      "isSuccess": true,
      "status": 200,
    };

    /// 👇 خُد الـ value فقط
    final list = (mockJson['value'] as List).map((e) => AppInfoModel.fromJson(e)).toList();

    return ApiResult.success(data: list);
  }
}
