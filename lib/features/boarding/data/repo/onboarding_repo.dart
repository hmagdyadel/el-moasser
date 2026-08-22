import 'package:el_moasser_app/features/boarding/data/models/on_boarding_response.dart';

import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart'  ;

class OnboardingRepo extends BaseRepository{
  final ApiService _apiService;

  OnboardingRepo(this._apiService);


  Future<ApiResult<List<OnBoardingModel>>> getOnboarding() async {
    return safeApiCall(() => _apiService.getOnBoarding("onboarding",));
  }
}