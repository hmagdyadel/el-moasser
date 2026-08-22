import 'package:el_moasser_app/features/login/data/models/login_response.dart';

import '../../../../core/models/success_response.dart';
import '../../../../core/models/verify_password_request.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';

class PersonsRepo extends BaseRepository {
  final ApiService _apiService;

  PersonsRepo(this._apiService);

  Future<ApiResult<List<UserDataModel>>> searchForPersons(
    String request,
  ) async {
    return safeApiCall(() => _apiService.searchForPerson(request));
  }

  Future<ApiResult<List<UserDataModel>>> getLinkedUsers() async {
    return safeApiCall(() => _apiService.getLinkedUsers());
  }

  Future<ApiResult<SuccessResponse>> sendAddRequest(
    Map<String, dynamic> targetUser,
  ) async {
    return safeApiCall(() => _apiService.sendAddRequest(targetUser));
  }

  Future<ApiResult<void>> unlinkDependents(String studentId) async {
    return safeApiCall(() => _apiService.unlinkDependents(studentId, true));
  }

  Future<ApiResult<bool>> verifyPassword(
    VerifyPasswordRequest verifyPasswordRequest,
  ) async {
    return safeApiCall(() => _apiService.verifyPassword(verifyPasswordRequest));
  }

  Future<ApiResult<void>> activateChild() async {
    return safeApiCall(() => _apiService.activateChild());
  }
}
