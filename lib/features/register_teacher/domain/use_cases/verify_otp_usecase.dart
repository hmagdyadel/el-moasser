// import '../../../../core/networking/api_result.dart';
// import '../../data/models/verify_otp.dart';
// import '../../data/repos/register_repo.dart';
//
// class VerifyOtpUseCase {
//   final RegisterRepo _repo;
//
//   VerifyOtpUseCase(this._repo);
//
//   Future<ApiResult> execute({
//     required String otp,
//     required String phoneNumber,
//   }) async {
//     final requestBody = VerifyOtpRequestBody(
//       otpCode: otp,
//       phoneNumber: phoneNumber,
//     );
//
//     return await _repo.verifyAccount(requestBody);
//   }
// }