

import '../../../../core/models/success_response.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../model/exam_details_response.dart';
import '../model/exams_response.dart';
import '../model/quiz_tracker_model.dart';
import '../model/send_exam_args.dart';

class ExamsRepo extends BaseRepository {
  final ApiService _apiService;

  ExamsRepo(this._apiService);

  Future<ApiResult<ExamsResponse>> getAllExams({
    String? courseId,
    required int pageNumber,
    required int pageSize,
    required bool isArchived,
    String? status,
    String? sortBy,
  }) async {
    return await safeApiCall(() => _apiService.getAllExams(courseId,pageNumber,pageSize,isArchived,status,sortBy));
  }

  Future<ApiResult<SuccessResponse>> createExam( SendExamArgs data) async {
    return await safeApiCall(() => _apiService.createExam(data));

  }

  Future<ApiResult<SuccessResponse>> archiveQuiz( String courseQuiz ,Map body) async {
    return await safeApiCall(() => _apiService.archiveQuiz(courseQuiz,body));

  }

  Future<ApiResult<QuizTrackerResponse>> getQuizTracker(String courseQuizId) async {
    return await safeApiCall(() => _apiService.getQuizTracker(courseQuizId));
  }

  Future<ApiResult<ExamDetailsModel>> getExamDetails(String quizId) async {
    return await safeApiCall(() => _apiService.getExamDetails(quizId));
  }

  Future<ApiResult<dynamic>> updateQuiz(
    String quizId,
    Map<String, dynamic> body,
  ) async {
    return await safeApiCall(() => _apiService.updateQuiz(quizId, body));
  }

  Future<ApiResult<SuccessResponse>> deleteQuiz(String courseQuizId) async {
    return await safeApiCall(() => _apiService.deleteQuiz(courseQuizId));
  }

  Future<ApiResult<dynamic>> resendQuiz(
    String quizId,
    Map<String, dynamic> body,
  ) async {
    return await safeApiCall(() => _apiService.resendQuiz(quizId, body));
  }

}
