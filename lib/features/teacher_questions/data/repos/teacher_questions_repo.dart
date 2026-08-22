
import 'package:el_moasser_app/core/models/success_response.dart';

import '../../../../../../core/networking/api_result.dart';
import '../../../../../../core/networking/api_service.dart';
import '../../../../../../core/networking/safe_call.dart';
import '../models/teacher_questions.dart';

class TeacherQuestionsRepo extends BaseRepository {
  final ApiService _apiService;

  TeacherQuestionsRepo(this._apiService);




  Future<ApiResult<TeacherQuestionResponse>> getTeacherQuestions(int pageNumber, int pageSize) async {

    final result = await safeApiCall(() => _apiService.getTeacherQuestions(pageNumber, pageSize));
    return result.when(
      success: (data) => ApiResult.success(data: data),
      failure: (error) => ApiResult.failure(error),
    );
  }

  Future<ApiResult<TeacherQuestionResponse>> getGpsQuestions({required int pageNumber, required int pageSize,required String subjectId,required List<String>treeIds}) async {

    final result = await safeApiCall(() => _apiService.getGpsQuestions(pageNumber, pageSize,subjectId ,treeIds));
    return result.when(
      success: (data) => ApiResult.success(data: data),
      failure: (error) => ApiResult.failure(error),
    );
  }

  Future<ApiResult<SuccessResponse>> createQuestion( Map<String, dynamic> data) async {
    final result = await safeApiCall(() => _apiService.createQuestion(data));
    return result.when(
      success: (data) => ApiResult.success(data: data),
      failure: (error) => ApiResult.failure(error),
    );
  }




  Future<ApiResult<SuccessResponse>> deleteQuestion( String id )async {
    final result = await safeApiCall(() => _apiService.deleteQuestion(id));
    return result.when(
      success: (data) => ApiResult.success(data: data),
      failure: (error) => ApiResult.failure(error),
    );
  }

  Future<ApiResult<SuccessResponse>> updateQuestion(String id, Map<String, dynamic> data) async {
    final result = await safeApiCall(() => _apiService.updateQuestion(id, data));
    return result.when(
      success: (data) => ApiResult.success(data: data),
      failure: (error) => ApiResult.failure(error),
    );
  }

  Future<ApiResult<SuccessResponse>> updateQuestionAnswers(String questionId, dynamic data) async {
    final result = await safeApiCall(() => _apiService.updateQuestionAnswers(questionId, data));
    return result.when(
      success: (data) => ApiResult.success(data: data),
      failure: (error) => ApiResult.failure(error),
    );
  }

}
