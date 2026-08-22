import 'package:freezed_annotation/freezed_annotation.dart';

part 'teacher_courses_main_state.freezed.dart';

@Freezed()
class TeacherCoursesMainState<T> with _$TeacherCoursesMainState<T> {
  const factory TeacherCoursesMainState.initial() = _Initial;
  const factory TeacherCoursesMainState.loading() = LoadingTeacherCourse;
  const factory TeacherCoursesMainState.empty() = EmptyTeacherCourse;
  const factory TeacherCoursesMainState.success(T data) = SuccessTeacherCourse<T>;
  const factory TeacherCoursesMainState.error({required String message}) = ErrorTeacherCourse;
}



