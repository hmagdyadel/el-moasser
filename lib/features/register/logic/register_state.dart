import 'package:freezed_annotation/freezed_annotation.dart';
part 'register_state.freezed.dart';

@Freezed()
class RegisterStates<T> with _$RegisterStates<T>{
  const factory RegisterStates.initial()=_Initial;
  const factory RegisterStates.loading()=Loading;
  const factory RegisterStates.dateTimePicker()=LoadingDateTimePicker;
  const factory RegisterStates.loaded()=Loaded;
  const factory RegisterStates.validScreen()=ValidScreen;
  const factory RegisterStates.emptyInput()=EmptyInput;
  const factory RegisterStates.invalidInput({required String message})=InvalidInput;
  const factory RegisterStates.validationErrors({required List<String> errors}) = ValidationErrors;
  const factory RegisterStates.successRegister(T data)=SuccessRegister<T>;
  const factory RegisterStates.successUpdate(T data)=SuccessUpdate<T>;
  const factory RegisterStates.successAddChild(T data)=SuccessAddChild<T>;
  const factory RegisterStates.error({ required String message, Map<String, List<String>>? fieldErrors,})=Error;
}