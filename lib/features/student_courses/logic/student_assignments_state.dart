import 'package:freezed_annotation/freezed_annotation.dart';
import '../../teacher_homework/data/model/homework_model.dart';

part 'student_assignments_state.freezed.dart';

@freezed
class StudentAssignmentsState with _$StudentAssignmentsState {
  const factory StudentAssignmentsState.initial() = _Initial;
  const factory StudentAssignmentsState.loading() = _Loading;
  const factory StudentAssignmentsState.empty() = _Empty;
  const factory StudentAssignmentsState.success(List<HomeworkItemModel> data) = _Success;
  const factory StudentAssignmentsState.submitSuccess() = _SubmitSuccess;
  const factory StudentAssignmentsState.error({required String message}) = _Error;
}
