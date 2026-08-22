import 'package:freezed_annotation/freezed_annotation.dart';

part 'edit_course_states.freezed.dart';

@Freezed()
class EditCourseStates with _$EditCourseStates {
  const factory EditCourseStates.initial() = _Initial;
  const factory EditCourseStates.loading() = Loading;
  const factory EditCourseStates.success() = Success;
  const factory EditCourseStates.error({required String message}) = Error;
}
