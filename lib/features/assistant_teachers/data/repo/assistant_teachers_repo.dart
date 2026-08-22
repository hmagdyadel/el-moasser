import '../../../../core/constants/string_constants.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../login/data/models/login_response.dart';
import '../models/course_moderator_model.dart';
import '../../../../core/networking/safe_call.dart';

class AssistantTeachersRepo extends BaseRepository {
  final ApiService _apiService;

  AssistantTeachersRepo(this._apiService);

  Future<ApiResult<CourseModeratorsResponse>> getAssistantTeachers(
    String courseId,
  ) async {
    final response = await safeApiCall(() => _apiService.getCourseModerators(courseId));
    return response.when(
      success: (data) => ApiResult.success(data: data ?? CourseModeratorsResponse(moderators: [])),
      failure: (error) => ApiResult.failure(error),
    );
  }

  Future<ApiResult<CourseModeratorModel>> addAssistantTeacher(
    String courseId,
    String targetUserId,
  ) async {
    return safeApiCall(
      () => _apiService.addCourseModerator(courseId, {
        'targetUserId': targetUserId,
        'courseRoleId': assistantRole,
      }),
    );
  }

  Future<ApiResult<dynamic>> deleteAssistantTeacher(
    String courseId,
    String teacherId,
  ) async {
    return safeApiCall(
      () => _apiService.deleteCourseModerator(courseId, teacherId),
    );
  }

  Future<ApiResult<List<UserDataModel>>> searchForTeacher(
    String searchKey,
  ) async {
    return safeApiCall(() => _apiService.searchForTeacher(searchKey));
  }
}
