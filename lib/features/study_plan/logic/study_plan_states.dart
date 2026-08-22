import 'package:freezed_annotation/freezed_annotation.dart';
part 'study_plan_states.freezed.dart';
@Freezed()
class StudyPlanStates<T> with _$StudyPlanStates<T>{
  const factory StudyPlanStates.initial()=InitialStudyPlan;
  const factory StudyPlanStates.loading()=LoadingStudyPlan;
  const factory StudyPlanStates.loaded()=LoadedStudyPlan;
  const factory StudyPlanStates.emptyInput()=EmptyInputStudyPlan;
  const factory StudyPlanStates.success(T data)=SuccessStudyPlan<T>;
  const factory StudyPlanStates.error({required String message})=ErrorStudyPlan;
}