import 'package:el_moasser_app/core/networking/api_error_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'forget_password_states.freezed.dart';
@Freezed()
class ForgetPasswordStates<T> with _$ForgetPasswordStates<T>{
  const factory ForgetPasswordStates.initial()=Initial;
  const factory ForgetPasswordStates.loading()=Loading;
  const factory ForgetPasswordStates.loaded()=Loaded;
  const factory ForgetPasswordStates.emptyInput()=EmptyInput;
  const factory ForgetPasswordStates.success(T data)=Success<T>;
  const factory ForgetPasswordStates.successRestPassword()=SuccessRestPassword;
  const factory ForgetPasswordStates.validationErrors({required List<String> errors}) = ValidationErrors;
  const factory ForgetPasswordStates.error({required ApiErrorModel message})=Error;
}