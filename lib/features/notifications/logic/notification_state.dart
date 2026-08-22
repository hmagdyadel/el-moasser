import 'package:freezed_annotation/freezed_annotation.dart';

import '../data/models/notification_response.dart';


part 'notification_state.freezed.dart';

@freezed
class NotificationState with _$NotificationState {

  const factory NotificationState.initial() = Initial;

  const factory NotificationState.loading() = LoadingNotificationState;

  // ✅ Separate success state for notifications list
  const factory NotificationState.notificationsSuccess(
      List<NotificationModel> notifications,
      ) = NotificationsSuccess;

  // ✅ Separate success state for notification count
  const factory NotificationState.countSuccess(
      int count,
      ) = CountSuccess;

  const factory NotificationState.error({
    required String message,
  }) = ErrorNotificationState;
}