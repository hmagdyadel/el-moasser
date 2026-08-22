import 'package:freezed_annotation/freezed_annotation.dart';

part 'teacher_subjects_states.freezed.dart';

@Freezed()
class TeacherSubjectsStates<T> with _$TeacherSubjectsStates<T> {
  const factory TeacherSubjectsStates.initial() = InitialTeacherSubjects;
  const factory TeacherSubjectsStates.loadingStages() = LoadingStages;
  const factory TeacherSubjectsStates.loadingTracks() = LoadingTracks;
  const factory TeacherSubjectsStates.loaded({@Default(0) int updateIndex}) = LoadedTeacherSubjects;
  const factory TeacherSubjectsStates.saving() = SavingTeacherSubjects;
  const factory TeacherSubjectsStates.saved({@Default(0) int updateIndex}) = SavedTeacherSubjects;
  const factory TeacherSubjectsStates.error({required String message}) = ErrorTeacherSubjects;
}
