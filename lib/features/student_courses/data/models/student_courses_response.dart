import 'student_course_model.dart';

class StudentCoursesResponse {
  final List<StudentCourseModel> currentCourseList;
  final List<StudentCourseModel> archivedCoursesList;

  StudentCoursesResponse({
    required this.currentCourseList,
    required this.archivedCoursesList,
  });
}
