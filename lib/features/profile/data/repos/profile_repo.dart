import 'package:dio/dio.dart';

import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../../../login/data/models/login_response.dart';
import '../models/gamification_model.dart';

class ProfileRepo extends BaseRepository {
  final ApiService _apiService;

  ProfileRepo(this._apiService);

  Future<ApiResult<UserDataModel>> getProfile() async {
    try {
      return await safeApiCall(() => _apiService.getProfile());
    } catch (e) {
      if (e is DioException) {
        final errorHandler = ErrorHandler.handle(e);
        return ApiResult.failure(errorHandler.apiErrorModel);
      }
      return ApiResult.failure(DataSource.unknown.getResponse());
    }
  }



  Future<ApiResult<GamificationModel>> getGamification() async {
    try {
      return await safeApiCall(() => _apiService.getGamification());
    } catch (e) {
      if (e is DioException) {
        final errorHandler = ErrorHandler.handle(e);
        return ApiResult.failure(errorHandler.apiErrorModel);
      }
      return ApiResult.failure(DataSource.unknown.getResponse());
    }
  }

  Future<ApiResult<void>> applyReferralCode(String referralCode) async {
    return safeApiCall(() => _apiService.applyReferralCode(referralCode));
  }

}
