import 'package:freezed_annotation/freezed_annotation.dart';
part 'systems_states.freezed.dart';
@Freezed()
class SystemsStates<T> with _$SystemsStates<T>{
  const factory SystemsStates.initialSystems()=InitialSystems;
  const factory SystemsStates.loadingSystems()=LoadingSystems;
  const factory SystemsStates.loadedSystems()=LoadedSystems;
  const factory SystemsStates.emptyInputSystems()=EmptyInputSystems;
  const factory SystemsStates.successSystems(T data)=SuccessSystems<T>;
  const factory SystemsStates.errorSystems({required String message})=ErrorSystems;
}