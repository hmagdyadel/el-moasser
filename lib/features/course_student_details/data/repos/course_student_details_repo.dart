import 'package:el_moasser_app/core/models/success_response.dart';
import 'package:el_moasser_app/features/teacher_courses/data/models/teacher_courses.dart';

import '../../../../core/helpers/time_helper.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../models/student_interaction_model.dart';
import '../models/weekly_stats_model.dart';


class CourseStudentDetailsRepo extends BaseRepository {
  // ignore: unused_field
  final ApiService _apiService;

  CourseStudentDetailsRepo(this._apiService);

  Future<ApiResult<StudentInteractionsResponse>> getStudentInteractions({required String studentId,required String courseId,bool useMock = false}) async {
    if (useMock) {
      await Future.delayed(const Duration(seconds: 2));
      return _getMockStudentInteractions();
    }

     return safeApiCall(() => _apiService.getStudentInteractions(courseId,studentId));

  }

  Future<ApiResult<List<TeacherCoursesModel>>> getTeacherStudentsInCourse(String studentId) async {
   return safeApiCall(() => _apiService.getTeacherStudentsInCourse(studentId));

  }
  Future<ApiResult<SuccessResponse>> notifyPerson( {required Map<String, dynamic> body,required String studentId,required String courseID}) async {

    return safeApiCall(() => _apiService.notifyPerson(courseID,studentId,body));
  }

  Future<ApiResult<WeeklyStatsModel>> getStudentWeeklyStats({required String courseId, required String studentId,required String chartType}) async {
    return safeApiCall(() => _apiService.getStudentWeeklyStats(courseId, studentId, chartType));
  }

  Future<ApiResult<SuccessResponse>> deleteStudentFromCourse({required String courseId, required String studentId}) async {
    return safeApiCall(() => _apiService.deleteStudentFromCourse(courseId, studentId));
  }

  ApiResult<StudentInteractionsResponse> _getMockStudentInteractions() {
    return ApiResult.success(
      data: StudentInteractionsResponse(items: dummyStudentInteractions),
    );
  }
  // ─── Dummy Data ───────────────────────────────────────────────────────────────

  final List<StudentInteractionModel> dummyStudentInteractions = [
    StudentInteractionModel(homeworkName: "واجب الجبر",             interactedAt: TimeHelper.stringToDateTime("2026-01-10T08:15:00.0000000"), type: StudentInteractionType.solved),
    StudentInteractionModel(homeworkName: "واجب الهندسة",           interactedAt: TimeHelper.stringToDateTime("2026-01-12T09:30:00.1234567"), type: StudentInteractionType.read),
    StudentInteractionModel(homeworkName: "اختبار الجبر",           interactedAt: TimeHelper.stringToDateTime("2026-01-15T11:00:00.9933333"), type: StudentInteractionType.quiz,   quizScore: 75),
    StudentInteractionModel(homeworkName: "واجب الفيزياء",          interactedAt: TimeHelper.stringToDateTime("2026-01-18T14:45:00.5000000"), type: StudentInteractionType.solved),
    StudentInteractionModel(homeworkName: "واجب الكيمياء",          interactedAt: TimeHelper.stringToDateTime("2026-01-20T17:20:00.3333333"), type: StudentInteractionType.read),
    StudentInteractionModel(homeworkName: "اختبار الفيزياء",        interactedAt: TimeHelper.stringToDateTime("2026-01-22T10:00:00.6666666"), type: StudentInteractionType.quiz,   quizScore: 90),
    StudentInteractionModel(homeworkName: "واجب التاريخ",           interactedAt: TimeHelper.stringToDateTime("2026-01-25T13:10:00.1111111"), type: StudentInteractionType.solved),
    StudentInteractionModel(homeworkName: "واجب الجغرافيا",         interactedAt: TimeHelper.stringToDateTime("2026-01-27T08:05:00.8888888"), type: StudentInteractionType.read),
    StudentInteractionModel(homeworkName: "اختبار الكيمياء",        interactedAt: TimeHelper.stringToDateTime("2026-01-29T12:30:00.2222222"), type: StudentInteractionType.quiz,   quizScore: 60),
    StudentInteractionModel(homeworkName: "واجب الأحياء",           interactedAt: TimeHelper.stringToDateTime("2026-02-01T15:00:00.7777777"), type: StudentInteractionType.solved),
    StudentInteractionModel(homeworkName: "واجب اللغة العربية",     interactedAt: TimeHelper.stringToDateTime("2026-02-03T17:45:00.4444444"), type: StudentInteractionType.read),
    StudentInteractionModel(homeworkName: "اختبار التاريخ",         interactedAt: TimeHelper.stringToDateTime("2026-02-05T10:15:00.9999999"), type: StudentInteractionType.quiz,   quizScore: 85),
    StudentInteractionModel(homeworkName: "واجب اللغة الإنجليزية", interactedAt: TimeHelper.stringToDateTime("2026-02-07T09:00:00.0000001"), type: StudentInteractionType.solved),
    StudentInteractionModel(homeworkName: "واجب الرياضيات",         interactedAt: TimeHelper.stringToDateTime("2026-02-08T14:20:00.5555555"), type: StudentInteractionType.read),
    StudentInteractionModel(homeworkName: "اختبار الأحياء",         interactedAt: TimeHelper.stringToDateTime("2026-02-10T15:22:00.9933333"), type: StudentInteractionType.quiz,   quizScore: 55),
    StudentInteractionModel(homeworkName: "واجب الفلسفة",           interactedAt: TimeHelper.stringToDateTime("2026-02-12T11:30:00.3333333"), type: StudentInteractionType.solved),
    StudentInteractionModel(homeworkName: "واجب علم النفس",         interactedAt: TimeHelper.stringToDateTime("2026-02-14T16:00:00.6666666"), type: StudentInteractionType.read),
    StudentInteractionModel(homeworkName: "اختبار الجغرافيا",       interactedAt: TimeHelper.stringToDateTime("2026-02-16T12:45:00.1234567"), type: StudentInteractionType.quiz,   quizScore: 95),
    StudentInteractionModel(homeworkName: "واجب الاقتصاد",          interactedAt: TimeHelper.stringToDateTime("2026-02-18T08:30:00.7777777"), type: StudentInteractionType.solved),
    StudentInteractionModel(homeworkName: "اختبار اللغة العربية",   interactedAt: TimeHelper.stringToDateTime("2026-02-20T13:15:00.9933333"), type: StudentInteractionType.quiz,   quizScore: 70),
  ];
}
