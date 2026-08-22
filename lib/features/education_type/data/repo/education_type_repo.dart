
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart'  ;
import '../model/education_type_response.dart';

class EducationTypeRepo extends BaseRepository{
  final ApiService _apiService;

  EducationTypeRepo(this._apiService);


  Future<ApiResult<List<EductionTypeModel>>> getEducationTypes() async {
    return safeApiCall(() => _apiService.getEducationTypes("education_type"));
  }


}