
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../models/gift_subject_response.dart';
import '../models/weekly_competition_response.dart';

class CompetitionRepo extends BaseRepository {
  final ApiService _apiService;

  CompetitionRepo(this._apiService);

  Future<ApiResult<WeeklyCompetitionResponse>> getCompetition() async {
    return await safeApiCall(() => _apiService.getCompetition());
  }

  Future<ApiResult<void>> claimWeeklyCompetition(String id) async {
    return await safeApiCall(() => _apiService.claimWeeklyCompetition(id));
  }

  Future<ApiResult<GiftSubjectResponse>> getGiftedSubjects() async {
    return await safeApiCall(() => _apiService.getGiftSubjectList());
  }

  Future<ApiResult<void>> redeemGift(Map<String, dynamic> body) async {
    return await safeApiCall(() => _apiService.redeemGift(body));
  }
}
