import 'package:el_moasser_app/features/teacher_courses/data/models/teacher_courses.dart';

import '../../../../../../core/networking/api_result.dart';
import '../../../../../../core/networking/api_service.dart';
import '../../../../../../core/networking/safe_call.dart';

class TeacherCoursesMainRepo extends BaseRepository {
  final ApiService _apiService;

  TeacherCoursesMainRepo(this._apiService);

  Future<ApiResult<List<TeacherCoursesModel>>> getTeacherCourses({
    bool useMock = false,
    String? subjectId,
    String? gradeId,
    String? termId,
    bool isArchived = false,
  }) async {
    if (useMock) {
      await Future.delayed(const Duration(seconds: 1));
      return _getMockData();
    }
    final result = await safeApiCall(
      () => _apiService.getTeacherCourses(
        subjectId: subjectId,
        gradeId: gradeId,
        termId: termId,
        isArchived: isArchived,
      ),
    );
    return result;
  }

  Future<ApiResult<dynamic>> createCourse({
    required String name,
    required String subjectId,
    required String startDate,
    required String endDate,
  }) async {
    return await safeApiCall(
      () => _apiService.createCourse({
        "name": name,
        "subjectId": subjectId,
        "startDate": startDate,
        "endDate": endDate,
      }),
    );
  }

  Future<ApiResult<dynamic>> updateCourse({
    required String courseId,
    required String name,
    required String endDate,
    required bool isArchived,
    String? startDate,
  }) async {
    final Map<String, dynamic> body = {
      "name": name,
      "endDate": endDate,
      "isArchived": isArchived,
    };
    if (startDate != null) {
      body["startDate"] = startDate;
    }
    return await safeApiCall(() => _apiService.updateCourse(courseId, body));
  }

  Future<ApiResult<dynamic>> archiveCourse({
    required String courseId,
    required bool isArchived,
  }) async {
    final Map<String, dynamic> body = {
      "isArchived": isArchived,
    };
    return await safeApiCall(() => _apiService.updateCourse(courseId, body));
  }

  Future<ApiResult<dynamic>> deleteCourse(String courseId) async {
    return await safeApiCall(() => _apiService.deleteCourse(courseId));
  }

  ApiResult<List<TeacherCoursesModel>> _getMockData() {
    return const ApiResult.success(data: []);
  }
}
