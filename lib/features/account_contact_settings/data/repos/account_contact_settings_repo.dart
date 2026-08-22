import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../../../register/data/models/resend_otp.dart';
import '../../../register/data/models/verify_otp.dart';
import '../../../register/data/models/verify_otp_response.dart';
import '../models/phone_verification_request.dart';
import '../models/reset_phone_email_request.dart';
import '../models/reset_phone_email_response.dart';

class AccountContactSettingsRepo extends BaseRepository {
  final ApiService _apiService;

  AccountContactSettingsRepo(this._apiService);

  Future<ApiResult<VerifyOTPResponse>> verifyAccount(
    VerifyOtpRequestBody verifyAccountRequestBody,
  ) async {
    return safeApiCall(
      () => _apiService.verifyAccount(verifyAccountRequestBody),
    );
  }

  Future<ApiResult<VerifyOTPResponse>> resendPhoneOtp(
    ResentOTPModel resendOTPModel,
  ) async {
    return safeApiCall(() => _apiService.resendPhoneOtp(resendOTPModel));
  }

  Future<ApiResult<ResetPhoneEmailResponse>> updatePhoneEmail(
    ResetPhoneEmailRequest request,
  ) async {
    return safeApiCall(() => _apiService.updatePhoneEmail(request));
  }

  // account_contact_settings_repo.dart

  Future<ApiResult<void>> verifyPhoneEmail(
      VerifyPhoneEmailRequest request,
      ) async {
    return safeApiCall(() => _apiService.verifyPhoneEmail(request));
  }

  Future<ApiResult<void>> phoneVerification(
      PhoneVerificationRequest request,
      ) async {
    return safeApiCall(() => _apiService.phoneVerification(request));
  }
}
