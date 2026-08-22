import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../model/grades_response.dart';

import '../../../../features/subjects/data/model/subject_list_response.dart';

class EducationGradesRepo extends BaseRepository {

  final ApiService _apiService;

  EducationGradesRepo(this._apiService);

  Future<ApiResult<List<GradesModel>>> getGrades() async {
    return safeApiCall(() => _apiService.getGrades("grade"));
  }
  Future<ApiResult<List<GradesModel>>> getTeacherGrades() async {
    return safeApiCall(() => _apiService.getTeacherGrades());
  }

  Future<ApiResult<List<TermModel>>> getTermsForGrade(String gradeId) async {
    return safeApiCall(() => _apiService.getTerms(gradeId));
  }

}
