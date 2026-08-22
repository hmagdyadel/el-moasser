import 'package:freezed_annotation/freezed_annotation.dart';


part 'settings_states.freezed.dart';

@freezed
class SettingsStates<T> with _$SettingsStates<T> {

  const factory SettingsStates.initial() = Initial;

  const factory SettingsStates.loading() = LoadingSettingsStates;


  const factory SettingsStates.success(T data) = SuccessSettingsStates<T>;

  const factory SettingsStates.error({required String message}) =
  ErrorSettingsStates;
}