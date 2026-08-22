import 'package:el_moasser_app/core/networking/api_error_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_state.freezed.dart';

@freezed
class LoginState with _$LoginState {
  const factory LoginState.initial() = _Initial;
  const factory LoginState.loading() = LoadingLogin;
  const factory LoginState.emptyInput() = EmptyInputLogin;
  const factory LoginState.success(dynamic data) = SuccessLogin;
  const factory LoginState.error({required ApiErrorModel error,}) = ErrorLogin;
  const factory LoginState.textChanged() = TextChangedLogin;
}