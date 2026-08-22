import '../../../../../../core/networking/api_result.dart';
import '../../../../../../core/networking/api_response_model.dart';
import '../../../../../../core/networking/api_service.dart';
import '../../../../../../core/networking/safe_call.dart';
import 'package:dio/dio.dart';
import '../models/student_course_model.dart';
import '../models/student_assignments_response.dart';

class StudentCoursesRepo extends BaseRepository {
  final ApiService _apiService;

  StudentCoursesRepo(this._apiService);

  Future<ApiResult<List<StudentCourseModel>>> getCourses({bool isArchived = false}) async {
    final result = await safeApiCall(() => _apiService.getStudentCourses(isArchived: isArchived));
    return result;
  }

  Future<ApiResult<String>> joinCourse(String courseCode) async {
    return await safeApiCall(() async {
      final response = await _apiService.joinCourse({"courseCode": courseCode});
      return ApiResponse<String>(
        isSuccess: response.isSuccess,
        value: response.successMessage ?? 'Success',
        status: response.status,
        errorMessage: response.errorMessage,
        validations: response.validations,
        successMessage: response.successMessage,
      );
    });
  }

  Future<ApiResult<String>> leaveCourse(String courseId) async {
    return await safeApiCall(() async {
      final response = await _apiService.leaveCourse(courseId);
      return ApiResponse<String>(
        isSuccess: response.isSuccess,
        value: response.successMessage ?? 'Success',
        status: response.status,
        errorMessage: response.errorMessage,
        validations: response.validations,
        successMessage: response.successMessage,
      );
    });
  }

  /// TEMP: fetch student assignments and dump the raw response so we can model it.
  Future<ApiResult<StudentAssignmentsResponseModel>> getStudentAssignments(
    String courseId,
  ) async {
    final result = await safeApiCall(
      () => _apiService.getStudentAssignments(courseId),
    );
    return result.when(
      success: (data) {
        final responseModel = StudentAssignmentsResponseModel.fromJson(data as Map<String, dynamic>);
        return ApiResult.success(data: responseModel);
      },
      failure: (error) => ApiResult.failure(error),
    );
  }

  Future<ApiResult<String>> toggleArchiveCourse(String courseId) async {
    return await safeApiCall(() async {
      final response = await _apiService.toggleArchiveCourse(courseId);
      return ApiResponse<String>(
        isSuccess: response.isSuccess,
        value: response.successMessage ?? 'Success',
        status: response.status,
        errorMessage: response.errorMessage,
        validations: response.validations,
        successMessage: response.successMessage,
      );
    });
  }

  Future<ApiResult<String>> respondToAssignment(String assignmentId, FormData data) async {
    return await safeApiCall(() async {
      final response = await _apiService.respondCourseAssignment(assignmentId, data);
      return ApiResponse<String>(
        isSuccess: response.isSuccess,
        value: response.successMessage ?? 'Success',
        status: response.status,
        errorMessage: response.errorMessage,
        validations: response.validations,
        successMessage: response.successMessage,
      );
    });
  }
}
