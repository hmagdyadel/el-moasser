import 'package:el_moasser_app/core/networking/api_error_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part  'persons_state.freezed.dart';

@Freezed()
class PersonsState<T> with _$PersonsState<T> {
  const factory PersonsState.initial() = _Initial;
  const factory PersonsState.loading() = Loading;
  const factory PersonsState.loaded() = Loaded;
  const factory PersonsState.empty() = Empty;
  const factory PersonsState.success(T data)=Success<T>;
  const factory PersonsState.successSearch(T data)=SuccessSearch<T>;
  const factory PersonsState.successAddRequest(T data)=SuccessAddRequest<T>;
  const factory PersonsState.error({required ApiErrorModel error}) = Error;
  const factory PersonsState.loadingVerifyPassword() = LoadingVerifyPassword;
  const factory PersonsState.loadingSeparateAccount() = LoadingSeparateAccount;
  const factory PersonsState.successSeparateAccount(T data) = SuccessSeparateAccount<T>;
  const factory PersonsState.successVerifyPassword(T data) = SuccessVerifyPassword<T>;
  const factory PersonsState.loadingActivate() = LoadingActivate;
  const factory PersonsState.successActivate(T data) = SuccessActivate<T>;
}
