import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../models/friend_request_response.dart';
import '../models/notification_count_response.dart';
import '../models/notification_response.dart';

class NotificationRepo extends BaseRepository {
  final ApiService _apiService;

  NotificationRepo(this._apiService);

  Future<ApiResult<List<NotificationModel>>> getNotifications({bool isCourse = false, String? courseId}) async {
    return safeApiCall(() => isCourse
        ? _apiService.getCourseNotifications(courseId: courseId)
        : _apiService.getNotifications());
  }

  Future<ApiResult<void>> markNotificationViewed(String notificationId) async {
    return safeApiCall(
      () => _apiService.markNotificationViewed(notificationId),
    );
  }

  Future<ApiResult<GeneralInformationResponse>> getGeneralInformation() async {
    return safeApiCall(() => _apiService.getGeneralInformation());
  }

  Future<ApiResult<void>> notificationsRespond(
    String notificationId,
    FriendRequestResponseModel friendRequestResponseModel,
  ) async {
    return safeApiCall(
      () => _apiService.notificationsRespond(
        notificationId,
        friendRequestResponseModel,
      ),
    );
  }

  Future<ApiResult<void>> handleCourseInvite(
    String requestId,
    bool accept,
  ) async {
    return safeApiCall(
      () => _apiService.handleCourseInvite(
        requestId,
        {'accept': accept},
      ),
    );
  }
}
