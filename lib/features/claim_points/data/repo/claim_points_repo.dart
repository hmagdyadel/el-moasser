import 'package:el_moasser_app/core/models/empty_response_model.dart';

import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../models/claim_points_model.dart';
import '../models/claim_response_model.dart';

class ClaimPointsRepo extends BaseRepository {
  final ApiService _apiService;

  ClaimPointsRepo(this._apiService);

  Future<ApiResult<ClaimResponseModel>> claimPoints(ClaimPointsModel claimPointsModel) async {
    return safeApiCall(() => _apiService.claimPoints(claimPointsModel));
  }
  Future<ApiResult<EmptyResponse>> accessLearningObject(String loID) async {
    return safeApiCall(() => _apiService.accessLearningObject(loID));
  }
  Future<ApiResult<EmptyResponse>> setTime(String loID,Map<String, dynamic> lastPositionSeconds) async {
    return safeApiCall(() => _apiService.setTime(loID,lastPositionSeconds));
  }
}
