import 'package:freezed_annotation/freezed_annotation.dart';


part 'course_student_details_states.freezed.dart';

@freezed
class CourseStudentDetailsStates<T> with _$CourseStudentDetailsStates<T> {

  const factory CourseStudentDetailsStates.initial() = _Initial;
  const factory CourseStudentDetailsStates.loading() = LoadingCourseStudentDetails;
  const factory CourseStudentDetailsStates.success(T data) = SuccessCourseStudentDetails<T>;

  const factory CourseStudentDetailsStates.empty() = _Empty;
  const factory CourseStudentDetailsStates.error({required String message}) = _Error;


  const factory CourseStudentDetailsStates.errorNotify({required String message}) = ErrorNotifyCourseStudentDetails;
  const factory CourseStudentDetailsStates.loadingSendingNotify() = LoadingSendingNotify;
  const factory CourseStudentDetailsStates.successNotify() = SuccessNotifyCourseStudentDetails;

  // const factory CourseStudentDetailsStates.loadingStats() = LoadingStatsCourseStudentDetails;
  // const factory CourseStudentDetailsStates.successStats(T data) = SuccessStatsCourseStudentDetails<T>;
  // const factory CourseStudentDetailsStates.errorStats({required String message}) = ErrorStatsCourseStudentDetails;
}
