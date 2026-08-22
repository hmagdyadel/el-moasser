import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_course_states.freezed.dart';

@Freezed()
class CreateCourseStates with _$CreateCourseStates {
  const factory CreateCourseStates.initial() = _Initial;
  const factory CreateCourseStates.loading() = Loading;
  const factory CreateCourseStates.success() = Success;
  const factory CreateCourseStates.error({required String message}) = Error;
}
