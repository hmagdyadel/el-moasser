import 'package:freezed_annotation/freezed_annotation.dart';

part 'teacher_home_states.freezed.dart';

@Freezed()
class TeacherHomeStates<T> with _$TeacherHomeStates<T> {
  const factory TeacherHomeStates.initial() = TeacherHomeInitial;
  const factory TeacherHomeStates.loading() = TeacherHomeLoading;
  const factory TeacherHomeStates.success(T data) = TeacherHomeSuccess<T>;
  const factory TeacherHomeStates.error(String message) = TeacherHomeError;
}
