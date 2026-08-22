import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/networking/api_result.dart';
import '../data/models/friend_request_response.dart';
import '../data/repo/notification_repo.dart';
import 'notification_state.dart';
import '../data/models/notification_response.dart';

class NotificationCubit extends Cubit<NotificationState> {
  final NotificationRepo _notificationRepo;

  // ✅ Store data locally for easier access
  List<NotificationModel> _notifications = [];
  int _notificationCount = 0;
  int _coursesNotificationCount = 0;
  int _weeklyCompetitionCount = 0;
  String? selectedTermKey;
  NotificationCubit(this._notificationRepo) : super(const NotificationState.initial());

  List<String>? terms=['first_term','second_term','extendable'];
  // ✅ Getter for notification count
  int get notificationCount => _notificationCount;
  int get coursesNotificationCount => _coursesNotificationCount;
  int get weeklyCompetitionCount => _weeklyCompetitionCount;
  // ✅ Getter for notifications
  List<NotificationModel> get notifications => _notifications;

  Future<void> getNotifications({bool isCourse = false, String? courseId}) async {
    debugPrint('Fetching notifications for isCourse: $isCourse, courseId: $courseId');
    try {
      emit(const NotificationState.loading());

      final response = await _notificationRepo.getNotifications(isCourse: isCourse, courseId: courseId);

      if (isClosed) return;

      response.when(
        success: (data) {
          _notifications = data ?? [];
          emit(NotificationState.notificationsSuccess(_notifications));
        },
        failure: (error) {
          emit(
            NotificationState.error(
              message: error.errorMessage ?? 'Unknown error occurred',
            ),
          );
        },
      );
    } catch (e) {
      if (isClosed) return;
      emit(NotificationState.error(message: e.toString()));
    }
  }

  Future<void> markAsViewed(String notificationId) async {
    try {
      // ✅ Work with local list - no casting needed!
      final updatedNotifications = _notifications.map((notification) {
        if (notification.id == notificationId) {
          return notification.copyWith(isViewed: true);
        }
        return notification;
      }).toList();

      // Update local cache
      _notifications = updatedNotifications;

      // Emit updated state immediately (optimistic update)
      emit(NotificationState.notificationsSuccess(_notifications));

      // Send to server in background
      _notificationRepo.markNotificationViewed(notificationId).then(
            (response) {
          response.when(
            success: (_) {
              debugPrint('Notification marked as viewed: $notificationId');
            },
            failure: (error) {
              debugPrint(
                'Failed to mark notification as viewed: ${error.errorMessage}',
              );

              // Revert changes on failure
              final revertedNotifications = _notifications.map((notification) {
                if (notification.id == notificationId) {
                  return notification.copyWith(isViewed: false);
                }
                return notification;
              }).toList();

              _notifications = revertedNotifications;
              emit(NotificationState.notificationsSuccess(_notifications));
            },
          );
        },
      );
    } catch (e) {
      debugPrint('Error marking notification as viewed: $e');
    }
  }


  /// Returns null on success, or the error message on failure.
  Future<String?> acceptFriendRequest(String notificationId) async {
    try {
      // ✅ Call backend API first, wait for response
      final response = await _notificationRepo.notificationsRespond(
        notificationId,
        const FriendRequestResponseModel(isAccepted: true),
      );

      if (isClosed) return 'Cubit is closed';

      return response.when(
        success: (_) {
          debugPrint('Friend request accepted successfully: $notificationId');

          // ✅ Only update UI after backend confirms success
          final updatedNotifications = _notifications.map((notification) {
            if (notification.id == notificationId) {
              return notification.copyWith(
                friendRequestStatus: 'accepted',
                isViewed: true,
              );
            }
            return notification;
          }).toList();

          _notifications = updatedNotifications;
          emit(NotificationState.notificationsSuccess(_notifications));
          return null; // success
        },
        failure: (error) {
          debugPrint('Failed to accept friend request: ${error.errorMessage}');
          return error.errorMessage ?? 'حدث خطأ غير متوقع';
        },
      );
    } catch (e) {
      debugPrint('Error accepting friend request: $e');
      return e.toString();
    }
  }

  /// Returns null on success, or the error message on failure.
  Future<String?> rejectFriendRequest(String notificationId) async {
    try {
      // ✅ Call backend API first, wait for response
      final response = await _notificationRepo.notificationsRespond(
        notificationId,
        const FriendRequestResponseModel(isAccepted: false),
      );

      if (isClosed) return 'Cubit is closed';

      return response.when(
        success: (_) {
          debugPrint('Friend request rejected successfully: $notificationId');

          // ✅ Only update UI after backend confirms success
          final updatedNotifications = _notifications.map((notification) {
            if (notification.id == notificationId) {
              return notification.copyWith(
                friendRequestStatus: 'rejected',
                isViewed: true,
              );
            }
            return notification;
          }).toList();

          _notifications = updatedNotifications;
          emit(NotificationState.notificationsSuccess(_notifications));
          return null; // success
        },
        failure: (error) {
          debugPrint('Failed to reject friend request: ${error.errorMessage}');
          return error.errorMessage ?? 'حدث خطأ غير متوقع';
        },
      );
    } catch (e) {
      debugPrint('Error rejecting friend request: $e');
      return e.toString();
    }
  }

  /// ✅ Accept course invite using the course request API
  /// Uses referenceId (course request ID) from the notification
  Future<String?> acceptCourseInvite(String notificationId) async {
    try {
      final notification = _notifications.firstWhere((n) => n.id == notificationId);
      final requestId = notification.referenceId;
      if (requestId == null || requestId.isEmpty) {
        return 'Missing course request ID';
      }

      final response = await _notificationRepo.handleCourseInvite(requestId, true);

      if (isClosed) return 'Cubit is closed';

      return response.when(
        success: (_) {
          debugPrint('Course invite accepted successfully: $notificationId');

          final updatedNotifications = _notifications.map((n) {
            if (n.id == notificationId) {
              return n.copyWith(friendRequestStatus: 'accepted', isViewed: true);
            }
            return n;
          }).toList();

          _notifications = updatedNotifications;
          emit(NotificationState.notificationsSuccess(_notifications));
          return null;
        },
        failure: (error) {
          debugPrint('Failed to accept course invite: ${error.errorMessage}');
          return error.errorMessage ?? 'حدث خطأ غير متوقع';
        },
      );
    } catch (e) {
      debugPrint('Error accepting course invite: $e');
      return e.toString();
    }
  }

  /// ✅ Reject course invite using the course request API
  /// Uses referenceId (course request ID) from the notification
  Future<String?> rejectCourseInvite(String notificationId) async {
    try {

      final notification = _notifications.firstWhere((n) => n.id == notificationId);

      final requestId = notification.referenceId;
      if (requestId == null || requestId.isEmpty) {
        return 'Missing course request ID';
      }

      final response = await _notificationRepo.handleCourseInvite(requestId, false);

      if (isClosed) return 'Cubit is closed';

      return response.when(
        success: (_) {
          debugPrint('Course invite rejected successfully: $notificationId');

          final updatedNotifications = _notifications.map((n) {
            if (n.id == notificationId) {
              return n.copyWith(friendRequestStatus: 'rejected', isViewed: true);
            }
            return n;
          }).toList();

          _notifications = updatedNotifications;
          emit(NotificationState.notificationsSuccess(_notifications));
          return null;
        },
        failure: (error) {
          debugPrint('Failed to reject course invite: ${error.errorMessage}');
          return error.errorMessage ?? 'حدث خطأ غير متوقع';
        },
      );
    } catch (e) {
      debugPrint('Error rejecting course invite: $e');
      return e.toString();
    }
  }

  void removeNotification(String notificationId) {
    try {
      final updatedNotifications = _notifications
          .where((notification) => notification.id != notificationId)
          .toList();

      _notifications = updatedNotifications;

      if (!isClosed) {
        emit(NotificationState.notificationsSuccess(_notifications));
      }

      debugPrint('Notification removed from list: $notificationId');
    } catch (e) {
      debugPrint('Error removing notification: $e');
    }
  }

  void resetNotificationCount() {
    _notificationCount = 0;
    emit(NotificationState.countSuccess(_notificationCount));
  }

  /// Clears the course-notifications badge (e.g. once the user opens the
  /// "my courses" tab). Local only — the count reappears on the next
  /// [getGeneralInformation] refresh if the backend still reports unread items.
  void resetCoursesNotificationCount() {
    if (_coursesNotificationCount == 0) return;
    _coursesNotificationCount = 0;
    emit(NotificationState.countSuccess(_notificationCount));
  }

  Future<void> getGeneralInformation() async {
    try {
      emit(const NotificationState.loading());
      final response = await _notificationRepo.getGeneralInformation();

      if (isClosed) return;

      response.when(
        success: (data) {
          _notificationCount = data?.unnotifiedCount ?? 0;
          _coursesNotificationCount = data?.unnotifiedCoursesCount ?? 0;
          _weeklyCompetitionCount = data?.weeklyMissionsCountCompleted ?? 0;
          terms=data?.terms??[];


          selectedTermKey=(terms?.isNotEmpty??false) ? terms!.first : "first_term";
          emit(NotificationState.countSuccess(_notificationCount));
        },
        failure: (error) {
          emit(
            NotificationState.error(
              message: error.errorMessage ?? 'Unknown error occurred',
            ),
          );
        },
      );
    } catch (e) {
      if (isClosed) return;
      emit(NotificationState.error(message: e.toString()));
    }
  }
}