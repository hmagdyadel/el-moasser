import 'package:freezed_annotation/freezed_annotation.dart';
part 'education_type_states.freezed.dart';
@Freezed()
class EducationTypeStates<T> with _$EducationTypeStates<T>{
  const factory EducationTypeStates.initialEducationType()=_InitialEducationType;
  const factory EducationTypeStates.loadingEducationType()=LoadingEducationType;
  const factory EducationTypeStates.emptyInputEducationType()=EmptyInputEducationType;
  const factory EducationTypeStates.successEducationType(T data)=SuccessEducationType<T>;
  const factory EducationTypeStates.errorEducationType({required String message})=ErrorEducationType;
}