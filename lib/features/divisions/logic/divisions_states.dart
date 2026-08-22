import 'package:freezed_annotation/freezed_annotation.dart';
part 'divisions_states.freezed.dart';
@Freezed()
class DivisionsStates<T> with _$DivisionsStates<T>{
  const factory DivisionsStates.initialDivisions()=InitialDivisions;
  const factory DivisionsStates.loadingDivisions()=LoadingDivisions;
  const factory DivisionsStates.loadedDivisions()=LoadedDivisions;
  const factory DivisionsStates.emptyInputDivisions()=EmptyInputDivisions;
  const factory DivisionsStates.successDivisions(T data)=SuccessDivisions<T>;
  const factory DivisionsStates.errorDivisions({required String message})=ErrorDivisions;
}