import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_count_response.g.dart';

@JsonSerializable()
class GeneralInformationResponse {
  int? unnotifiedCount;
  // The API returns this as `unreadCourseNotificationsCount`.
  @JsonKey(name: 'unreadCourseNotificationsCount')
  int? unnotifiedCoursesCount;
  int? weeklyMissionsCountCompleted;
  List<String>? terms;

  GeneralInformationResponse({
    required this.unnotifiedCount,
    this.unnotifiedCoursesCount,
    this.weeklyMissionsCountCompleted,
    this.terms,
  });

  Map<String, dynamic> toJson() =>
      _$GeneralInformationResponseToJson(this);

  factory GeneralInformationResponse.fromJson(
      Map<String, dynamic> json,
      ) =>
      _$GeneralInformationResponseFromJson(json);
}