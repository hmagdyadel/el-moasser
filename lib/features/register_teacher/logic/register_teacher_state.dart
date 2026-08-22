import 'package:freezed_annotation/freezed_annotation.dart';
part 'register_teacher_state.freezed.dart';

@Freezed()
class RegisterTeacherState<T> with _$RegisterTeacherState<T>{
   const factory RegisterTeacherState.initial()=_Initial;
   const factory RegisterTeacherState.loading()=Loading;
   const factory RegisterTeacherState.validationErrors({required List<String> errors}) = ValidationErrors;
  const factory RegisterTeacherState.emptyInput()=EmptyInput;

  // const factory RegisterTeacherState.dateTimePicker()=LoadingDateTimePicker;
   const factory RegisterTeacherState.loaded({T? data})=Loaded<T>;
  // const factory RegisterTeacherState.validScreen()=ValidScreen;
  // const factory RegisterTeacherState.invalidInput({required String message})=InvalidInput;

  const factory RegisterTeacherState.successRegister(T data)=SuccessRegister<T>;
  // const factory RegisterTeacherState.successUpdate(T data)=SuccessUpdate<T>;
  // const factory RegisterTeacherState.successAddChild(T data)=SuccessAddChild<T>;
   const factory RegisterTeacherState.error({ required String message, Map<String, List<String>>? fieldErrors,})=Error;
}