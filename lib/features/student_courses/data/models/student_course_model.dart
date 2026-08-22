import 'package:el_moasser_app/features/subjects/data/model/subject_list_response.dart';
import 'package:el_moasser_app/features/teacher_channel/data/model/channel_response.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../core/models/subscribers_model.dart';

part 'student_course_model.g.dart';

@JsonSerializable()
class StudentCourseModel {
  final String? id;
  final String? name;
  final bool? isArchived;
  final SubjectModel? subject;
  @JsonKey(name: 'students')
  final List<SubscriberModel>? studentList;
  final String? startDate;
  final String? endDate;
  final String? code;
  final ChannelModel? channel;
  final int? studentCount;
  final String? teacherName;
  final String? teacherProfileImage;

  StudentCourseModel({
    this.id,
    this.name,
    this.isArchived,
    this.subject,
    this.studentList,
    this.startDate,
    this.endDate,
    this.code,
    this.channel,
    this.studentCount,
    this.teacherName,
    this.teacherProfileImage,
  });

  factory StudentCourseModel.fromJson(Map<String, dynamic> json) =>
      _$StudentCourseModelFromJson(json);

  Map<String, dynamic> toJson() => _$StudentCourseModelToJson(this);
}
