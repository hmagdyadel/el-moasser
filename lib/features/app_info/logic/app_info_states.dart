import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_info_states.freezed.dart';

@Freezed()
class AppInfoStatus<T> with _$AppInfoStatus<T> {
  const factory AppInfoStatus.initial() = AppInfoInitial;

  const factory AppInfoStatus.loading() = AppInfoLoading;

  const factory AppInfoStatus.error({required String message}) = AppInfoError;

  const factory AppInfoStatus.success(T data) = AppInfoSuccess<T>;

  const factory AppInfoStatus.userBan() = UserBan;

  const factory AppInfoStatus.appStatus() = AppStatus;

  const factory AppInfoStatus.appVersion(T data) = AppVersion<T>;

  const factory AppInfoStatus.userVerified({required bool state}) =
      UserVerified;
}
