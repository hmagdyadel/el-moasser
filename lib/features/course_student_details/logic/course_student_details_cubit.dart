import 'package:el_moasser_app/features/teacher_courses/data/models/teacher_courses.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/networking/api_result.dart';
import '../data/models/student_interaction_model.dart';
import '../data/models/weekly_stats_model.dart';
import '../data/repos/course_student_details_repo.dart';
import 'course_student_details_states.dart';

class CourseStudentDetailsCubit extends Cubit<CourseStudentDetailsStates> {
  final CourseStudentDetailsRepo _repo;

  CourseStudentDetailsCubit(this._repo) : super(const CourseStudentDetailsStates.initial());

  List<TeacherCoursesModel> allCourseForStudentList = [];

  Future<void> getTeacherStudentsInCourse({required String courseId, required String studentId, required String chart}) async {
    allCourseForStudentList.clear();
    emit(const CourseStudentDetailsStates.loading());

    final response = await _repo.getTeacherStudentsInCourse(studentId);

    await response.when(
      success: (data) async {
        allCourseForStudentList = data ?? [];
        if (allCourseForStudentList.isNotEmpty) {
          // Default to the course passed in, or the first one if not found
          bool containsCourse = allCourseForStudentList.any((c) => c.id == courseId);
          String targetCourseId = containsCourse ? courseId : allCourseForStudentList.first.id!;
          await fetchCourseData(courseId: targetCourseId, studentId: studentId, chart: chart);
        } else {
          // An empty list does not mean there is nothing to show. This endpoint
          // answers with the courses the signed-in teacher owns with the
          // student, so a moderator gets nothing back even for a course they
          // moderate — while the stats and interactions endpoints below answer
          // for them perfectly well. The caller already knows which course the
          // student was opened from, so use that instead of giving up.
          if (courseId.isNotEmpty) {
            await fetchCourseData(courseId: courseId, studentId: studentId, chart: chart);
          } else {
            emit(const CourseStudentDetailsStates.success(null));
          }
        }
      },
      failure: (error) {
        emit(CourseStudentDetailsStates.error(
          message: error.errorMessage ?? 'Unknown Error',
        ));
      },
    );
  }

  List<StudentInteractionModel> studentInteraction = [];
  WeeklyStatsModel? weeklyStatsModel;

  Future<void> fetchCourseData({required String courseId, required String studentId, required String chart}) async {
    emit(const CourseStudentDetailsStates.loading());
    studentInteraction = [];
    weeklyStatsModel = null;

    var statsFuture = _repo.getStudentWeeklyStats(courseId: courseId, studentId: studentId, chartType: chart);
    var interactionsFuture = _repo.getStudentInteractions(courseId: courseId, studentId: studentId);

    var statsResponse = await statsFuture;
    var interactionsResponse = await interactionsFuture;

    bool hasError = false;
    String errorMessage = 'Unknown Error';

    statsResponse.when(
      success: (data) => weeklyStatsModel = data,
      failure: (error) {
        hasError = true;
        errorMessage = error.errorMessage ?? errorMessage;
      }
    );

    interactionsResponse.when(
      success: (data) => studentInteraction = data?.items ?? [],
      failure: (error) {
        hasError = true;
        errorMessage = error.errorMessage ?? errorMessage;
      }
    );

    if (hasError) {
      emit(CourseStudentDetailsStates.error(message: errorMessage));
    } else {
      emit(const CourseStudentDetailsStates.success(null));
    }
  }

  Future<void> getStudentWeeklyStats({required String courseId, required String studentId, required String chart}) async {
    emit(const CourseStudentDetailsStates.loading());
    final response = await _repo.getStudentWeeklyStats(courseId: courseId, studentId: studentId, chartType: chart);
    response.when(
      success: (data) {
        weeklyStatsModel = data;
        emit(CourseStudentDetailsStates.success(data));
      },
      failure: (error) {
        emit(CourseStudentDetailsStates.error(message: error.errorMessage ?? 'Unknown Error'));
      },
    );
  }

  Future<void> notifyPerson({required String personType, required String message, required String studentId, required String courseId}) async {
    emit(const CourseStudentDetailsStates.loadingSendingNotify());
    Map<String, dynamic> data = {
      'target': personType,
      'body': message,
    };
    final response = await _repo.notifyPerson(courseID: courseId, studentId: studentId, body: data);

    response.when(
      success: (data) {
        emit(const CourseStudentDetailsStates.successNotify());
      },
      failure: (error) {
        emit(CourseStudentDetailsStates.errorNotify(
          message: error.errorMessage ?? 'Unknown Error',
        ));
      },
    );
  }

  Future<void> deleteStudentFromCourse({required String courseId, required String studentId,}) async {
    emit(const CourseStudentDetailsStates.loading());
    final response = await _repo.deleteStudentFromCourse(courseId: courseId, studentId: studentId, );
    response.when(
      success: (data) {
        emit(CourseStudentDetailsStates.success(data));
      },
      failure: (error) {
        emit(CourseStudentDetailsStates.error(message: error.errorMessage ?? 'Unknown Error'));
      },
    );
  }

}
