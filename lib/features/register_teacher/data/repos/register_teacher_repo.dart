// import 'package:dio/dio.dart';
// import 'package:http/http.dart' hide MultipartFile;
// import 'package:image_picker/image_picker.dart';
// import 'package:path/path.dart';
//
// import '../../../../core/networking/api_error_handler.dart';
// import '../../../../core/networking/api_result.dart';
// import '../../../../core/networking/api_service.dart';
// import '../../../../core/networking/safe_call.dart';
// import '../../../login/data/models/login_response.dart';
// import '../models/register_request_body.dart';
// import '../models/resend_otp.dart';
// import '../models/separate_child_request.dart';
// import '../models/verify_otp.dart';
// import '../models/verify_otp_response.dart';
//
 import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../../../login/data/models/login_response.dart';
import '../../../register/data/models/register_request_body.dart';
import '../../../register/data/models/resend_otp.dart';
import '../../../register/data/models/verify_otp.dart';
import '../../../register/data/models/verify_otp_response.dart';

class RegisterTeacherRepo extends BaseRepository {
   final ApiService _apiService;

   RegisterTeacherRepo(this._apiService);

  Future<ApiResult<LoginDataModel>> registration(RegisterRequestBody registrationRequestBody) async {
    return safeApiCall(() => _apiService.register(registrationRequestBody, "AppUtilities().fcmToken"));
  }
//
  Future<ApiResult<VerifyOTPResponse>> verifyAccount(VerifyOtpRequestBody verifyAccountRequestBody) async {
    return safeApiCall(() => _apiService.verifyAccount(verifyAccountRequestBody));
  }

  Future<ApiResult<VerifyOTPResponse>> resendPhoneOtp(ResentOTPModel resendOTPModel) async {
    return safeApiCall(() => _apiService.resendPhoneOtp(resendOTPModel));
  }
//
//   Future<ApiResult<UserDataModel>> updateProfile({
//     required Map<String, dynamic> json,
//     XFile? avatarFile,
//   }) async {
//     try {
//       // Create FormData from the model
//       FormData formData = FormData.fromMap(json);
//
//       // Add the avatar file if it exists
//       if (avatarFile != null) {
//         // Get the file extension to determine content type
//         final fileExtension = extension(avatarFile.path).toLowerCase();
//         MediaType contentType;
//
//         // Determine the content type based on file extension
//         switch (fileExtension) {
//           case '.svg':
//             contentType = MediaType('image', 'svg+xml');
//             break;
//           case '.png':
//             contentType = MediaType('image', 'png');
//             break;
//           case '.jpg':
//           case '.jpeg':
//             contentType = MediaType('image', 'jpeg');
//             break;
//           case '.gif':
//             contentType = MediaType('image', 'gif');
//             break;
//           case '.webp':
//             contentType = MediaType('image', 'webp');
//             break;
//           default:
//             contentType = MediaType('image', 'jpeg');
//         }
//
//         MultipartFile avatarMultipartFile = await MultipartFile.fromFile(
//           avatarFile.path,
//           filename: basename(avatarFile.path),
//           contentType: contentType,
//           headers: {}
//         );
//
//
//         formData.files.add(MapEntry('avatarFile', avatarMultipartFile));
//       }
//
//       return safeApiCall(() => _apiService.updateProfile(formData));
//     } catch (e) {
//       return ApiResult.failure(DataSource.unknown.getResponse());
//     }
//   }
//
//   Future<ApiResult<UserDataModel>> createDependentChild(Map<String, dynamic> child) async {
//     return safeApiCall(() => _apiService.createDependentChild(child, true));
//   }
//
//   Future<ApiResult<void>> separateChild(String studentId, SeparateChildRequest separateChildRequest) async {
//     return safeApiCall(() => _apiService.separateChild(studentId, separateChildRequest, true));
//   }
//
//
 }
