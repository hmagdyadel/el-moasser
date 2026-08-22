import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../data/models/teacher_course_student_model.dart';
import '../../data/repo/course_students_repo.dart';
import 'course_students_state.dart';

class CourseStudentsCubit extends Cubit<CourseStudentsState> {
  final CourseStudentsRepo repo;

  CourseStudentsCubit(this.repo) : super(const CourseStudentsState.initial());

  Future<void> getCourseStudents(String courseId) async {
    emit(const CourseStudentsState.loading());
    final result = await repo.getCourseStudents(courseId);
    result.when(
      success: (data) => emit(CourseStudentsState.success(data ?? TeacherCourseStudentsResponse())),
      failure: (error) => emit(CourseStudentsState.error(error)),
    );
  }
}
