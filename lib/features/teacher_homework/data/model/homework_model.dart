import 'package:easy_localization/easy_localization.dart';
import 'package:json_annotation/json_annotation.dart';
import '../../../../core/models/subscribers_model.dart';

part 'homework_model.g.dart';

/// Lifecycle state of a homework assignment, derived from [HomeworkItemModel].
///
/// - [sent]        → already sent to students (isDraft == false)
/// - [scheduled]   → draft with a start date set (will be sent later)
/// - [readyToSend] → draft without a start date yet
enum HomeworkStatus {
  sent,
  scheduled,
  readyToSend;

  /// The value to send as `?status=` when filtering the list server side.
  ///
  /// Read off the vocabulary [HomeworkItemModel.status] already parses, which
  /// is why `readyToSend` maps to `draft` and `scheduled` to `upcoming` rather
  /// than to their own names.
  ///
  /// The mapping is lossy in one direction, and only the backend can close it:
  /// `sent`, `active` and `completed` all display as [sent] here, so a
  /// `status=sent` page holds whichever of the three the server decides that
  /// name covers. Same for [scheduled], where `scheduled` and `upcoming` both
  /// land in one bucket.
  String get query => switch (this) {
        HomeworkStatus.sent => 'sent',
        HomeworkStatus.scheduled => 'upcoming',
        HomeworkStatus.readyToSend => 'draft',
      };
}

// ──────────────────────────────────────────────
// Homework List Item (one card in the list)
// ──────────────────────────────────────────────

@JsonSerializable()
class HomeworkItemModel {
  final String? id;
  final String? name;
  final String? description;
  final String? creatorName;
  final String? creatorProfileImage;
  final String? creatorGender;

  /// True when the signed-in teacher created this assignment. The creator label
  /// is only worth showing for work someone else contributed.
  final bool? isCreatedByOwner;
  final String? attachmentUrl;
  final DateTime? startDate;
  @JsonKey(name: 'dueDate')
  final DateTime? endDate;
  final DateTime? createdAt;
  final bool? isSent;
  @JsonKey(name: 'totalStudentsCount')
  final int? totalStudents;
  static Object? _readRespondCount(Map json, String key) {
    return json['respondCount'] ?? json['resolvedCount'];
  }

  @JsonKey(readValue: _readRespondCount)
  final int? solvedStudents;
  final bool? isDraft;
  @JsonKey(name: 'coursesCount')
  final int? coursesCount;
  final String? assignmentId;
  final String? courseId;
  final String? courseName;
  static Object? _readStudentAvatars(Map json, String key) {
    final raw = json['studentPreviews'] ?? json['students'];
    if (raw is List) {
      return raw.map((e) {
        if (e is Map<String, dynamic>) {
          return <String, dynamic>{
            ...e,
            // Normalize studentPreviews keys → SubscriberModel keys
            if (e.containsKey('studentId') && !e.containsKey('id'))
              'id': e['studentId'],
            if (e.containsKey('name') && !e.containsKey('fullName'))
              'fullName': e['name'],
          };
        }
        return e;
      }).toList();
    }
    return raw;
  }

  @JsonKey(readValue: _readStudentAvatars)
  final List<SubscriberModel>? studentAvatars;
  final bool? isArchived;
  final int? numberOfDays;
  @JsonKey(name: 'status')
  final String? studentStatus;
  final HomeworkTrackerModel? tracker;
  final bool? canRespond;

  HomeworkItemModel({
    this.id,
    this.name,
    this.description,
    this.attachmentUrl,
    this.startDate,
    this.endDate,
    this.createdAt,
    this.isSent,
    this.totalStudents,
    this.solvedStudents,
    this.isDraft,
    this.coursesCount,
    this.assignmentId,
    this.courseId,
    this.courseName,
    this.studentAvatars,
    this.isArchived,
    this.numberOfDays,
    this.studentStatus,
    this.tracker,
    this.canRespond,
    this.creatorName,
    this.creatorProfileImage,
    this.creatorGender,
    this.isCreatedByOwner,
  });

  factory HomeworkItemModel.fromJson(Map<String, dynamic> json) =>
      _$HomeworkItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$HomeworkItemModelToJson(this);

  /// The description to render, or null when there is nothing worth showing.
  /// Assignments created without one come back as an empty string (and
  /// occasionally the literal "null"), which must not leave an empty gap.
  String? get displayDescription {
    final value = description?.trim();
    if (value == null || value.isEmpty || value == 'null') return null;
    return value;
  }

  String get formattedDateRange {
    if (startDate == null || endDate == null) return 'ready_to_send_date'.tr();
    final locale = Intl.getCurrentLocale();
    final start = DateFormat('dd', locale).format(startDate!);
    final end = DateFormat('dd MMMM yyyy', locale).format(endDate!);
    return '$start ${'date_range_to'.tr()} $end';
  }

  /// Fraction of the assignment window that has elapsed, clamped to 0..1.
  ///
  /// Anchored to [startDate] so the bar lines up with the dates rendered
  /// beneath it in the banner. Falls back to [createdAt] for drafts that carry
  /// no start date yet.
  double get progress {
    final start = (startDate ?? createdAt)?.toLocal();
    final end = endDate?.toLocal();
    if (start == null || end == null) return 0.0;

    final totalSeconds = end.difference(start).inSeconds;
    if (totalSeconds <= 0) return 1.0;

    final elapsedSeconds = DateTime.now().difference(start).inSeconds;
    return (elapsedSeconds / totalSeconds).clamp(0.0, 1.0);
  }

  /// Whether the submission window has already closed.
  bool get isExpired {
    final end = endDate?.toLocal();
    return end != null && DateTime.now().isAfter(end);
  }

  /// Whether the student may still submit a response to this assignment.
  ///
  /// The API is the authority through [canRespond]; when it is absent we fall
  /// back to the due date so an expired assignment is never submittable.
  bool get canStudentRespond => canRespond ?? !isExpired;

  int get remainingDays {
    if (endDate == null) return 0;
    final diff = endDate!.difference(DateTime.now()).inDays;
    return diff > 0 ? diff : 0;
  }

  /// Derives the lifecycle [HomeworkStatus] of this assignment.
  ///
  /// - A draft (not yet published) is always [HomeworkStatus.readyToSend],
  ///   regardless of any [startDate] the backend may carry — editing a draft
  ///   (e.g. its number of days) must not turn it into a scheduled one.
  /// - A published assignment with a future [startDate] is
  ///   [HomeworkStatus.scheduled] ("upcoming"): it auto-publishes to students
  ///   once the date is reached.
  /// - A published assignment whose start date has passed is
  ///   [HomeworkStatus.sent].
  HomeworkStatus get status {
    // The backend now returns an explicit lifecycle status; trust it when it's a
    // recognized value. Deriving status locally from startDate/hasStarted was
    // wrong for already-sent assignments: startDate arrives as a UTC wall-clock
    // without a timezone suffix, so on a UTC+ device it re-interprets a few
    // hours into the future and a "sent" homework showed as "scheduled".
    switch (studentStatus?.toLowerCase()) {
      case 'sent':
      case 'active':
      case 'completed':
        return HomeworkStatus.sent;
      case 'upcoming':
      case 'scheduled':
        return HomeworkStatus.scheduled;
      case 'ready_to_send':
      case 'draft':
        return HomeworkStatus.readyToSend;
    }

    // Fallback heuristic for responses that don't carry a status string.
    if (isDraft == true) return HomeworkStatus.readyToSend;
    if (startDate != null && !hasStarted) return HomeworkStatus.scheduled;
    return HomeworkStatus.sent;
  }

  /// Whether the assignment's start date has already passed.
  ///
  /// The list API returns [startDate] as a UTC wall-clock without a timezone
  /// suffix (so Dart parses it as local). We re-interpret it as UTC and compare
  /// against the current UTC time to match the backend, which rejects resending
  /// an assignment that "hasn't started yet".
  bool get hasStarted {
    if (studentStatus != null) {
      final s = studentStatus!.toLowerCase();
      if (s == 'sent' || s == 'active' || s == 'completed') return true;
    }
    if (startDate == null) return false;
    final start = startDate!.isUtc
        ? startDate!
        : DateTime.utc(
            startDate!.year,
            startDate!.month,
            startDate!.day,
            startDate!.hour,
            startDate!.minute,
            startDate!.second,
            startDate!.millisecond,
          );
    return !start.isAfter(DateTime.now());
  }
}

// ──────────────────────────────────────────────
// Homework Tracker (for student assignments)
// ──────────────────────────────────────────────

@JsonSerializable()
class HomeworkTrackerModel {
  final String? id;
  final String? status;
  final DateTime? actionDate;
  final String? reply;
  final String? attachmentUrl;

  HomeworkTrackerModel({
    this.id,
    this.status,
    this.actionDate,
    this.reply,
    this.attachmentUrl,
  });

  factory HomeworkTrackerModel.fromJson(Map<String, dynamic> json) =>
      _$HomeworkTrackerModelFromJson(json);

  Map<String, dynamic> toJson() => _$HomeworkTrackerModelToJson(this);
}

// ──────────────────────────────────────────────
// Student inside a homework course tab
// ──────────────────────────────────────────────

enum StudentHomeworkType { solved, read, unread }

@JsonSerializable()
class StudentHomeworkModel {
  final String? studentId;
  @JsonKey(name: 'name')
  final String? studentName;
  @JsonKey(name: 'profileImage')
  final String? studentImage;
  // The assignment-students endpoint doesn't return gender; it's kept here so
  // the value is used automatically if the backend starts sending it. Until
  // then the details screen resolves gender from the homework's studentAvatars.
  final String? gender;
  @JsonKey(name: 'actionDate')
  final DateTime? interactedAt;
  @JsonKey(name: 'trackerStatus')
  final String? trackerStatus;
  final String? reply;
  final String? responseAttachmentUrl;

  StudentHomeworkModel({
    this.studentId,
    this.studentName,
    this.studentImage,
    this.gender,
    this.interactedAt,
    this.trackerStatus,
    this.reply,
    this.responseAttachmentUrl,
  });

  StudentHomeworkType get type {
    if (trackerStatus == 'respond' || reply != null || responseAttachmentUrl != null) return StudentHomeworkType.solved;
    if (trackerStatus == 'seen') return StudentHomeworkType.read;
    return StudentHomeworkType.unread;
  }

  factory StudentHomeworkModel.fromJson(Map<String, dynamic> json) =>
      _$StudentHomeworkModelFromJson(json);

  Map<String, dynamic> toJson() => _$StudentHomeworkModelToJson(this);

  String get formattedDate =>
      interactedAt != null ? DateFormat('dd/MM/yyyy').format(interactedAt!) : '';

  String get formattedTime =>
      interactedAt != null ? DateFormat('hh:mm a').format(interactedAt!) : '';
}

// ──────────────────────────────────────────────
// Course tab in homework details
// ──────────────────────────────────────────────

@JsonSerializable()
class HomeworkCourseModel {
  final String? id;
  final String? name;
  final List<StudentHomeworkModel>? students;

  HomeworkCourseModel({
    this.id,
    this.name,
    this.students,
  });

  factory HomeworkCourseModel.fromJson(Map<String, dynamic> json) =>
      _$HomeworkCourseModelFromJson(json);

  Map<String, dynamic> toJson() => _$HomeworkCourseModelToJson(this);
}

// ──────────────────────────────────────────────
// Full homework detail (details screen)
// ──────────────────────────────────────────────

@JsonSerializable()
class HomeworkDetailModel {
  final String? id;
  final String? name;
  final String? description;
  final String? subjectName;
  final String? gradeName;
  final DateTime? startDate;
  final DateTime? endDate;
  final String? status; // "sent" | "ready_to_send"
  final double? progress; // 0.0 → 1.0
  final int? totalStudents;
  final List<HomeworkCourseModel>? courses;
  final String? image;

  HomeworkDetailModel({
    this.id,
    this.name,
    this.description,
    this.subjectName,
    this.gradeName,
    this.startDate,
    this.endDate,
    this.status,
    this.progress,
    this.totalStudents,
    this.courses,
    this.image,
  });

  factory HomeworkDetailModel.fromJson(Map<String, dynamic> json) =>
      _$HomeworkDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$HomeworkDetailModelToJson(this);

  bool get isSent => status == 'sent' || status == 'upcoming' || status == 'active' || status == 'completed';

  String get formattedStartDate =>
      startDate != null ? DateFormat('dd MMMM yyyy', Intl.getCurrentLocale()).format(startDate!) : '';

  String get formattedEndDate =>
      endDate != null ? DateFormat('dd MMMM yyyy', Intl.getCurrentLocale()).format(endDate!) : '';
}
