import 'package:el_moasser_app/core/networking/api_service.dart';
import 'package:el_moasser_app/core/networking/api_result.dart';
import 'package:el_moasser_app/core/networking/safe_call.dart';
import '../models/teacher_course_student_model.dart';

class CourseStudentsRepo extends BaseRepository {
  final ApiService _apiService;

  CourseStudentsRepo(this._apiService);

  Future<ApiResult<TeacherCourseStudentsResponse>> getCourseStudents(String courseId) async {
    final result = await safeApiCall(() => _apiService.getTeacherCourseStudents(courseId));
    return result.when(
      success: (data) => ApiResult.success(data: data ?? TeacherCourseStudentsResponse()),
      failure: (error) => ApiResult.failure(error),
    );
  }
}
