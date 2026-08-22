import 'package:easy_localization/easy_localization.dart';
import 'package:json_annotation/json_annotation.dart';
import '../../../../core/models/subscribers_model.dart';

part 'exams_response.g.dart';

@JsonSerializable()
class ExamsResponse {
  List<ExamModel>? items;
  final int? pageNumber;
  final int? pageSize;
  final int? totalCount;

  ExamsResponse({this.items, this.pageNumber, this.pageSize, this.totalCount});

  factory ExamsResponse.fromJson(Map<String, dynamic> json) =>
      _$ExamsResponseFromJson(json);
  Map<String, dynamic> toJson() => _$ExamsResponseToJson(this);
}

@JsonSerializable()
class ExamModel {
  final String? id;
  final String? courseQuizId;
  final String? name;
  final String? courseName;
  final String? subjectName;
  final String? gradeName;
  final String? termName;
  final String? description;
  final bool? isRandomize;
  final bool? isArchived;
  final int? questionCount;
  final DateTime? startDate;
  final DateTime? dueDate;
  final String? status;
  final String? createdAt;
  final int? totalStudents;
  @JsonKey(name: 'solvedCount')
  final int? solvedStudents;
  final bool? isDraft;
  final int? numberOfDays;
  final String? creatorName;
  final String? creatorProfileImage;
  final String? creatorGender;
  final String? distributorName;
  final String? distributorProfileImage;
  final String? distributorGender;

  /// True when the signed-in teacher distributed this quiz. The contributor
  /// label is only worth showing for work someone else contributed.
  final bool? isDistributedByOwner;
  @JsonKey(readValue: _readStudentAvatars)
  final List<SubscriberModel>? studentAvatars;

  /// The quiz payload fills in the distributor for course listings and only the
  /// creator elsewhere, so either side can be the one to credit.
  String? get contributorName => (distributorName?.trim().isNotEmpty ?? false)
      ? distributorName
      : creatorName;

  String? get contributorProfileImage =>
      distributorProfileImage ?? creatorProfileImage;

  String? get contributorGender => distributorGender ?? creatorGender;

  ExamModel({
    this.id,
    this.courseQuizId,
    this.isRandomize,
    this.description,
    this.name,
    this.courseName,
    this.subjectName,
    this.gradeName,
    this.termName,
    this.createdAt,
    this.isArchived,
    this.questionCount,
    this.dueDate,
    this.startDate,
    this.status,
    this.totalStudents,
    this.solvedStudents,
    this.isDraft,
    this.numberOfDays,
    this.studentAvatars,
    this.creatorName,
    this.creatorProfileImage,
    this.creatorGender,
    this.distributorName,
    this.distributorProfileImage,
    this.distributorGender,
    this.isDistributedByOwner,
  });

  factory ExamModel.fromJson(Map<String, dynamic> json) =>
      _$ExamModelFromJson(json);
  Map<String, dynamic> toJson() => _$ExamModelToJson(this);
  String get formattedDateRange {
    if (startDate == null || dueDate == null) return 'ready_to_send_date'.tr();
    final locale = Intl.getCurrentLocale();
    final start = DateFormat('dd', locale).format(startDate!);
    final end = DateFormat('dd MMMM yyyy', locale).format(dueDate!);
    return '$start ${'date_range_to'.tr()} $end';
  }

  /// Fraction of the quiz window that has elapsed, clamped to 0..1.
  ///
  /// Returns null when the window can't be determined — missing dates, or a
  /// due date at/before the start date — so callers can hide the timeline
  /// rather than render a meaningless bar.
  double? get timelineProgress {
    final start = startDate?.toLocal();
    final end = dueDate?.toLocal();
    if (start == null || end == null) return null;

    final totalSeconds = end.difference(start).inSeconds;
    if (totalSeconds <= 0) return null;

    final elapsedSeconds = DateTime.now().difference(start).inSeconds;
    return (elapsedSeconds / totalSeconds).clamp(0.0, 1.0);
  }

  bool get hasStarted {
    if (status != null) {
      final s = status!.toLowerCase();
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

  static Object? _readStudentAvatars(Map json, String key) {
    return json['studentAvatars'] ?? json['studentPreviews'];
  }

  /// The `?status=` value that fetches one of [computedStatus]'s buckets.
  ///
  /// [uiStatus] is the bucket the filter sheet works in ("sent", "scheduled",
  /// "readytosend"); null, or anything unrecognised, means no filter.
  ///
  /// `scheduled` maps to `upcoming` because that is the name the backend uses
  /// for it — see [computedStatus], which translates the same value the other
  /// way. The bucket does not round-trip perfectly: a distributed quiz whose
  /// start date is still ahead comes back as `sent`, and only the start date
  /// separates the two. Those rows will arrive under `status=sent` and still
  /// render as scheduled until the backend can filter on the derived state.
  static String? queryFor(String? uiStatus) => switch (uiStatus?.toLowerCase()) {
        'sent' => 'sent',
        'scheduled' => 'upcoming',
        'readytosend' => 'draft',
        _ => null,
      };

  String get computedStatus {
    final s = status?.toLowerCase() ?? '';

    // Archived is terminal, regardless of dates.
    if (s == "archived") return "archived";

    // A draft hasn't been distributed yet → "ready to send".
    if (s == "draft" || isDraft == true) return "readytosend";

    // The backend marks a distributed quiz "sent" (or "upcoming") as soon as
    // it's created, even when its start date is still in the future — it only
    // reaches students on that date. Such a quiz is "scheduled" until its start
    // date arrives, then "sent". The status field alone can't tell the two
    // apart, so we derive it from the start date. This is what lets the
    // Scheduled group sort and filter correctly.
    if (s == "upcoming") return "scheduled";
    if (startDate != null && !hasStarted) return "scheduled";

    // A status present but already started (or a past/no start date) → sent.
    return s.isNotEmpty ? s : "sent";
  }
}
