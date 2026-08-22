import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/networking/api_error_model.dart';
import '../../data/models/teacher_course_student_model.dart';

part 'course_students_state.freezed.dart';

@freezed
class CourseStudentsState with _$CourseStudentsState {
  const factory CourseStudentsState.initial() = _Initial;
  const factory CourseStudentsState.loading() = _Loading;
  const factory CourseStudentsState.success(TeacherCourseStudentsResponse response) = _Success;
  const factory CourseStudentsState.error(ApiErrorModel error) = _Error;
}
