import 'package:el_moasser_app/core/models/empty_response_model.dart';
import 'package:el_moasser_app/features/forget_password/data/model/check_otp_request.dart';
import 'package:el_moasser_app/features/forget_password/data/model/check_otp_response.dart';
import 'package:el_moasser_app/features/forget_password/data/model/reset_password_request.dart';
import 'package:el_moasser_app/features/forget_password/data/model/send_otp_request.dart';
import 'package:el_moasser_app/features/forget_password/data/model/send_otp_response.dart';

import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';

class ForgetPasswordRepo extends BaseRepository {
  final ApiService _apiService;

  ForgetPasswordRepo(this._apiService);

  Future<ApiResult<SendOtpResponse>> sendOtp(SendOtpRequest request) async {
    return safeApiCall(() => _apiService.sendOtp(request));
  }

  Future<ApiResult<CheckOtpResponse>> checkOtp(CheckOtpRequest checkOtpRequest) async {

    return safeApiCall(() => _apiService.checkOtp(checkOtpRequest));
  }

  Future<ApiResult<EmptyResponse>> resetPassword(ResetPasswordRequest resetPasswordRequest) async {
    return safeApiCall(() => _apiService.resetPassword(resetPasswordRequest));
  }




  /* Future<ApiResult<SendOtpResponse>> sendOtp2(SendOtpRequest sendOtpRequest) async {
    try {
      return await safeApiCall(() => _apiService.sendOtp(sendOtpRequest,));
    } catch (e) {
      if (e is DioException) {
        final errorHandler = ErrorHandler.handle(e);
        return ApiResult.failure(errorHandler.apiErrorModel);
      }
      return ApiResult.failure(DataSource.unknown.getResponse());
    }
  }

*/
/*

    Future<ApiResult<CheckOtpResponse>> checkOtp(CheckOtpRequest checkOtpRequest) async {
    try {
      return await safeApiCall(() => _apiService.checkOtp(checkOtpRequest));
    } catch (e) {
      if (e is DioException) {
        final errorHandler = ErrorHandler.handle(e);
        return ApiResult.failure(errorHandler.apiErrorModel);
      }
      return ApiResult.failure(DataSource.unknown.getResponse());
    }
  }

     Future<ApiResult<ResetPasswordResponse>> resetPassword(ResetPasswordRequest resetPasswordRequest) async {
    try {
      return await safeApiCall(() => _apiService.resetPassword(resetPasswordRequest));
    } catch (e) {
      if (e is DioException) {
        final errorHandler = ErrorHandler.handle(e);
        return ApiResult.failure(errorHandler.apiErrorModel);
      }
      return ApiResult.failure(DataSource.unknown.getResponse());
    }
  }

    Future<ApiResult<SendOtpResponse>> resendOtp(SendOtpRequest sendOtpRequest) async {
    try {
      return await safeApiCall(() => _apiService.resendOtp(sendOtpRequest));
    } catch (e) {
      if (e is DioException) {
        final errorHandler = ErrorHandler.handle(e);
        return ApiResult.failure(errorHandler.apiErrorModel);
      }
      return ApiResult.failure(DataSource.unknown.getResponse());
    }
  }

  */
}
