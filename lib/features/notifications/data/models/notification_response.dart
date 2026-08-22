import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';
import 'package:json_annotation/json_annotation.dart';

part 'notification_response.g.dart';

@JsonSerializable()
class NotificationsResponse {
  @JsonKey(name: 'value')
  List<NotificationModel>? notifications;

  NotificationsResponse({this.notifications});

  factory NotificationsResponse.fromJson(Map<String, dynamic> json) =>
      _$NotificationsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationsResponseToJson(this);
}

@JsonSerializable()
class NotificationModel {
  final String id;
  final String title;
  final String body;
  final String? gender;
  final String userId;
  final String? iconPath;
  final bool isViewed;
  final DateTime createdAt;

  // ✅ New fields for friend request notifications
  final String? type; // "friend_request" or other types
  final String? fromUserId;
  final String? fromUserName;

  /// The sender's own profile picture. Returned by the API all along but never
  /// parsed, which is why the cards fell back to [iconPath] — a generic icon
  /// for most types — and the sender's avatar went missing.
  final String? fromUserImage;

  /// The sender's gender, which decides the default avatar when they have no
  /// picture. The list endpoint sends this rather than the top-level [gender],
  /// so reading only the latter left every fallback neutral.
  final String? fromUserGender;
  final String? referenceId;
  final String? metadata;

  // ✅ Local state tracking for friend request status (not from API)
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String? friendRequestStatus; // "pending", "accepted", "rejected"

  NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.userId,
    this.gender,
    required this.isViewed,
    required this.createdAt,
    required this.iconPath,
    this.type,
    this.fromUserId,
    this.fromUserName,
    this.fromUserImage,
    this.fromUserGender,
    this.referenceId,
    this.metadata,
    this.friendRequestStatus = 'pending', // Default to pending
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationModelToJson(this);

  /// ✅ CopyWith method for immutable updates
  NotificationModel copyWith({
    String? id,
    String? title,
    String? body,
    String? userId,
    String? iconPath,
    bool? isViewed,
    DateTime? createdAt,
    String? type,
    String? fromUserId,
    String? fromUserName,
    String? fromUserImage,
    String? fromUserGender,
    String? referenceId,
    String? metadata,
    String? friendRequestStatus,
    String? gender,
  }) {
    return NotificationModel(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      userId: userId ?? this.userId,
      gender: gender ?? this.gender,
      iconPath: iconPath ?? this.iconPath,
      isViewed: isViewed ?? this.isViewed,
      createdAt: createdAt ?? this.createdAt,
      type: type ?? this.type,
      fromUserId: fromUserId ?? this.fromUserId,
      fromUserName: fromUserName ?? this.fromUserName,
      fromUserImage: fromUserImage ?? this.fromUserImage,
      fromUserGender: fromUserGender ?? this.fromUserGender,
      referenceId: referenceId ?? this.referenceId,
      metadata: metadata ?? this.metadata,
      friendRequestStatus: friendRequestStatus ?? this.friendRequestStatus,
    );
  }

  // ✅ Helper getters
  bool get isFriendRequest => type == 'friend_request';
  bool get isCourseInviteRequest => type == 'course_invite_request';
  bool get isModeratorRequest => type == 'moderator_request';
  bool get isCourseJoinRequest => type == 'course_join_request';
  bool get isPending => friendRequestStatus == 'pending';
  bool get isAccepted => friendRequestStatus == 'accepted';
  bool get isRejected => friendRequestStatus == 'rejected';

  Map<String, dynamic>? get parsedMetadata {
    if (metadata == null || metadata!.isEmpty) return null;
    try {
      return jsonDecode(metadata!) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  /// Reads the first non-empty value out of [metadata] for any of [keys].
  ///
  /// The lookup is case-insensitive because the backend ships PascalCase keys
  /// ("CourseName") that don't match the casing used elsewhere in the app, and
  /// a single mismatch used to render as an empty name.
  String? _metaValue(List<String> keys) {
    final data = parsedMetadata;
    if (data == null) return null;
    for (final key in keys) {
      for (final entry in data.entries) {
        if (entry.key.toLowerCase() != key.toLowerCase()) continue;
        final value = entry.value;
        if (value is String && value.trim().isNotEmpty) return value.trim();
      }
    }
    return null;
  }

  /// Reads a boolean out of [metadata] for any of [keys], case-insensitively.
  /// The backend has been seen sending these both as JSON booleans and as
  /// strings, so both are accepted.
  bool? _metaBool(List<String> keys) {
    final data = parsedMetadata;
    if (data == null) return null;
    for (final key in keys) {
      for (final entry in data.entries) {
        if (entry.key.toLowerCase() != key.toLowerCase()) continue;
        final value = entry.value;
        if (value is bool) return value;
        if (value is String) {
          final normalized = value.trim().toLowerCase();
          if (normalized == 'true') return true;
          if (normalized == 'false') return false;
        }
      }
    }
    return null;
  }

  /// A moderator accepting a supervision invite comes back as a plain "alert"
  /// whose sentence names neither the course nor the person, so the metadata is
  /// the only thing that identifies it.
  ///
  /// An `Accepted` flag next to a course is *not* enough on its own: a student
  /// accepting a course invite arrives with the very same shape, and was being
  /// shown the supervision sentence on top of the backend's own correct one
  /// ("قبل الطالب دعوتك للانضمام إلى الدورة"). A moderator-specific key has to
  /// be present as well.
  ///
  /// Only acceptance is templated — a decline (`Accepted: false`) keeps the
  /// backend's own wording, since there is no confirmed copy for it. Anything
  /// failing this check also keeps the backend copy, with the course and the
  /// person listed beside it instead.
  bool get isModeratorInviteAccepted =>
      _metaBool(const ['Accepted']) == true &&
      courseName != null &&
      _metaValue(const ['ModeratorName', 'ModeratorId', 'ModeratorUserId']) !=
          null;

  /// Whether [getNotificationBody] renders one of the app's own templates,
  /// which name the course and the person inside the sentence. When false the
  /// body is the backend's fixed copy and those names have to be shown beside
  /// it instead.
  bool get bodyNamesCourseAndSender =>
      isCourseInviteRequest || isCourseJoinRequest || isModeratorRequest || isModeratorInviteAccepted;

  /// The course this notification is about, when the backend sends one.
  ///
  /// Only the request notifications carry metadata; plain alerts ("a student
  /// accepted your invitation") arrive with `metadata: null`, so there is
  /// nothing to show for them until the backend fills it in.
  String? get courseName => _metaValue(const ['CourseName', 'course_name']);

  /// Who the notification is about — the teacher, the assistant teacher or the
  /// student, depending on its type. Alerts carry no metadata, so the
  /// Whether this notification came from a person rather than from the system.
  /// Only those have an avatar to show; the rest keep the app's own icon.
  bool get hasSender =>
      (fromUserId?.trim().isNotEmpty ?? false) ||
      (fromUserName?.trim().isNotEmpty ?? false);

  /// The sender's picture, or empty so [profileImageWidget] falls through to
  /// the default avatar. Deliberately not [iconPath]: that carries whatever
  /// image the notification type ships with, which is not the person.
  String get senderImage =>
      (fromUserImage?.trim().isNotEmpty ?? false) ? fromUserImage!.trim() : '';

  /// Null when the payload does not say, which renders the neutral silhouette
  /// rather than defaulting everyone to male.
  bool? get isSenderMale {
    // fromUserGender is what the notifications list carries; `gender` is kept
    // as a fallback for the payloads that use it instead.
    final value = (fromUserGender ?? gender)?.trim().toLowerCase();
    if (value == null || value.isEmpty) return null;
    return value != 'female';
  }

  /// top-level `fromUserName` is the fallback.
  String? get senderName {
    // A join request is about the student asking to join, while the other types
    // are about the teacher or assistant teacher who sent the request.
    final fromMetadata = _metaValue(isCourseJoinRequest
        ? const ['UserName', 'TeacherName', 'ModeratorName', 'SenderName']
        : const ['TeacherName', 'ModeratorName', 'UserName', 'SenderName']);
    if (fromMetadata != null) return fromMetadata;
    final fallback = fromUserName?.trim();
    return (fallback == null || fallback.isEmpty) ? null : fallback;
  }

  /// Label to put in front of [senderName]. The role is only known for the
  /// request types; anything else gets a neutral "From".
  String get senderLabelKey {
    if (isModeratorRequest) return 'notification_assistant_teacher';
    if (isCourseInviteRequest) return 'notification_teacher';
    if (isCourseJoinRequest) return 'notification_student';
    return 'notification_from';
  }

  /// The backend sends the title and body of typed notifications as raw
  /// translation keys ("Notification.CourseJoinRequestTitle"). Any type the app
  /// doesn't special-case therefore showed the key itself to the user, so a key
  /// is translated here whenever a translation for it exists.
  String _translatedOrRaw(String value) {
    if (!value.startsWith('Notification.') || value.contains(' ')) return value;
    // Args are passed even for titles: it costs nothing when the translation
    // has no placeholders, and stops an unhandled templated body from showing
    // its literal "{}" markers.
    final translated = value.tr(args: [senderName ?? '', courseName ?? '']);
    return translated == value ? value : translated;
  }

  String getNotificationTitle(BuildContext context) {
    if (isCourseInviteRequest) {
      return "Notification.CourseInviteTitle".tr();
    }
    if (isCourseJoinRequest) {
      return "Notification.CourseJoinRequestTitle".tr();
    }
    if (isModeratorRequest) {
      return "Notification.ModeratorRequestTitle".tr();
    }
    return _translatedOrRaw(title);
  }

  String getNotificationBody(BuildContext context) {
    // The templated bodies always go through tr(args:) — a template rendered
    // without args keeps its literal "{}" placeholders, which is worse than a
    // missing name. The bottom sheet lists whatever names are known separately.
    final name = senderName ?? '';
    final course = courseName ?? '';
    if (isCourseInviteRequest) {
      return "Notification.CourseInviteBody".tr(args: [name, course]);
    }
    if (isCourseJoinRequest) {
      return "Notification.CourseJoinRequestBody".tr(args: [name, course]);
    }
    if (isModeratorRequest) {
      return "Notification.ModeratorRequestBody".tr(args: [name, course]);
    }
    // Course first, then the moderator who accepted.
    if (isModeratorInviteAccepted) {
      return "Notification.ModeratorInviteAcceptedBody".tr(args: [course, name]);
    }
    return _translatedOrRaw(body);
  }
}