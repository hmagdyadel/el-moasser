import 'package:el_moasser_app/features/subjects/data/model/subject_list_response.dart';
import 'package:el_moasser_app/features/teacher_channel/data/model/channel_response.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../core/models/subscribers_model.dart';
part 'teacher_courses.g.dart';

@JsonSerializable()
class TeacherCoursesModel {
  final String? id;
  final String? name;
  final bool? isArchived;
   bool isSelected;
  final SubjectModel? subject;
  final String? subjectId;
  final String? subjectName;
  @JsonKey(name: 'students')
  final List<SubscriberModel>? studentList;
  final String? startDate;
  final String? endDate;
  final String? code;
  final ChannelModel? channel;
  final int? unreadNotificationsCount;

  TeacherCoursesModel({
     this.id,
     this.name,
     this.isArchived,
     this.isSelected=false,
     this.subject,
     this.studentList,
     this.startDate,
     this.endDate,
     this.subjectId,
     this.subjectName,
     this.code,
     this.channel,
     this.unreadNotificationsCount,
  });

  /// True once [endDate] is in the past. An ended course is read-only: no
  /// students, assignments or quizzes may be added to it.
  bool get isEnded {
    if (endDate == null) return false;
    final parsed = DateTime.tryParse(endDate!);
    return parsed != null && parsed.isBefore(DateTime.now());
  }

  TeacherCoursesModel copyWith({
    String? id,
    String? name,
    bool? isArchived,
    SubjectModel? subject,
    List<SubscriberModel>? studentList,
    String? startDate,
    String? endDate,
    String? code,
    int? unreadNotificationsCount,
  }) {
    return TeacherCoursesModel(
      id: id ?? this.id,
      name: name ?? this.name,
      isArchived: isArchived ?? this.isArchived,
      subject: subject ?? this.subject,
      studentList: studentList ?? this.studentList,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      code: code ?? this.code,
      unreadNotificationsCount: unreadNotificationsCount ?? this.unreadNotificationsCount,
    );
  }

  factory TeacherCoursesModel.fromJson(Map<String, dynamic> json) =>
      _$TeacherCoursesModelFromJson(json);

  Map<String, dynamic> toJson() => _$TeacherCoursesModelToJson(this);
}
