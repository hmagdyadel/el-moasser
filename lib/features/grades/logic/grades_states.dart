import 'package:freezed_annotation/freezed_annotation.dart';
part 'grades_states.freezed.dart';
@Freezed()
class GradesStates<T> with _$GradesStates<T>{
  const factory GradesStates.initialGrades()=InitialGrades;
  const factory GradesStates.loadingGrades()=LoadingGrades;
  const factory GradesStates.loadedGrades()=LoadedGrades;
  const factory GradesStates.emptyInputGrades()=EmptyInputGrades;
  const factory GradesStates.successGrades(T data)=SuccessGrades<T>;
  const factory GradesStates.errorGrades({required String message})=ErrorGrades;
}