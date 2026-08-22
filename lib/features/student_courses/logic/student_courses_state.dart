import 'package:freezed_annotation/freezed_annotation.dart';

part 'student_courses_state.freezed.dart';

@Freezed()
class StudentCoursesState<T> with _$StudentCoursesState<T> {
  const factory StudentCoursesState.initial() = _Initial;
  const factory StudentCoursesState.loading() = _Loading;
  const factory StudentCoursesState.empty() = _Empty;
  const factory StudentCoursesState.success(T data) = _Success<T>;
  const factory StudentCoursesState.error({required String message}) = _Error;
}
