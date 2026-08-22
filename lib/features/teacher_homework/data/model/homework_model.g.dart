// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'homework_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HomeworkItemModel _$HomeworkItemModelFromJson(Map<String, dynamic> json) =>
    HomeworkItemModel(
      id: json['id'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      attachmentUrl: json['attachmentUrl'] as String?,
      startDate: json['startDate'] == null
          ? null
          : DateTime.parse(json['startDate'] as String),
      endDate: json['dueDate'] == null
          ? null
          : DateTime.parse(json['dueDate'] as String),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      isSent: json['isSent'] as bool?,
      totalStudents: (json['totalStudentsCount'] as num?)?.toInt(),
      solvedStudents:
          (HomeworkItemModel._readRespondCount(json, 'solvedStudents') as num?)
              ?.toInt(),
      isDraft: json['isDraft'] as bool?,
      coursesCount: (json['coursesCount'] as num?)?.toInt(),
      assignmentId: json['assignmentId'] as String?,
      courseId: json['courseId'] as String?,
      courseName: json['courseName'] as String?,
      studentAvatars:
          (HomeworkItemModel._readStudentAvatars(json, 'studentAvatars')
                  as List<dynamic>?)
              ?.map((e) => SubscriberModel.fromJson(e as Map<String, dynamic>))
              .toList(),
      isArchived: json['isArchived'] as bool?,
      numberOfDays: (json['numberOfDays'] as num?)?.toInt(),
      studentStatus: json['status'] as String?,
      tracker: json['tracker'] == null
          ? null
          : HomeworkTrackerModel.fromJson(
              json['tracker'] as Map<String, dynamic>,
            ),
      canRespond: json['canRespond'] as bool?,
      creatorName: json['creatorName'] as String?,
      creatorProfileImage: json['creatorProfileImage'] as String?,
      creatorGender: json['creatorGender'] as String?,
      isCreatedByOwner: json['isCreatedByOwner'] as bool?,
    );

Map<String, dynamic> _$HomeworkItemModelToJson(HomeworkItemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'creatorName': instance.creatorName,
      'creatorProfileImage': instance.creatorProfileImage,
      'creatorGender': instance.creatorGender,
      'isCreatedByOwner': instance.isCreatedByOwner,
      'attachmentUrl': instance.attachmentUrl,
      'startDate': instance.startDate?.toIso8601String(),
      'dueDate': instance.endDate?.toIso8601String(),
      'createdAt': instance.createdAt?.toIso8601String(),
      'isSent': instance.isSent,
      'totalStudentsCount': instance.totalStudents,
      'solvedStudents': instance.solvedStudents,
      'isDraft': instance.isDraft,
      'coursesCount': instance.coursesCount,
      'assignmentId': instance.assignmentId,
      'courseId': instance.courseId,
      'courseName': instance.courseName,
      'studentAvatars': instance.studentAvatars,
      'isArchived': instance.isArchived,
      'numberOfDays': instance.numberOfDays,
      'status': instance.studentStatus,
      'tracker': instance.tracker,
      'canRespond': instance.canRespond,
    };

HomeworkTrackerModel _$HomeworkTrackerModelFromJson(
  Map<String, dynamic> json,
) => HomeworkTrackerModel(
  id: json['id'] as String?,
  status: json['status'] as String?,
  actionDate: json['actionDate'] == null
      ? null
      : DateTime.parse(json['actionDate'] as String),
  reply: json['reply'] as String?,
  attachmentUrl: json['attachmentUrl'] as String?,
);

Map<String, dynamic> _$HomeworkTrackerModelToJson(
  HomeworkTrackerModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'status': instance.status,
  'actionDate': instance.actionDate?.toIso8601String(),
  'reply': instance.reply,
  'attachmentUrl': instance.attachmentUrl,
};

StudentHomeworkModel _$StudentHomeworkModelFromJson(
  Map<String, dynamic> json,
) => StudentHomeworkModel(
  studentId: json['studentId'] as String?,
  studentName: json['name'] as String?,
  studentImage: json['profileImage'] as String?,
  gender: json['gender'] as String?,
  interactedAt: json['actionDate'] == null
      ? null
      : DateTime.parse(json['actionDate'] as String),
  trackerStatus: json['trackerStatus'] as String?,
  reply: json['reply'] as String?,
  responseAttachmentUrl: json['responseAttachmentUrl'] as String?,
);

Map<String, dynamic> _$StudentHomeworkModelToJson(
  StudentHomeworkModel instance,
) => <String, dynamic>{
  'studentId': instance.studentId,
  'name': instance.studentName,
  'profileImage': instance.studentImage,
  'gender': instance.gender,
  'actionDate': instance.interactedAt?.toIso8601String(),
  'trackerStatus': instance.trackerStatus,
  'reply': instance.reply,
  'responseAttachmentUrl': instance.responseAttachmentUrl,
};

HomeworkCourseModel _$HomeworkCourseModelFromJson(Map<String, dynamic> json) =>
    HomeworkCourseModel(
      id: json['id'] as String?,
      name: json['name'] as String?,
      students: (json['students'] as List<dynamic>?)
          ?.map((e) => StudentHomeworkModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$HomeworkCourseModelToJson(
  HomeworkCourseModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'students': instance.students,
};

HomeworkDetailModel _$HomeworkDetailModelFromJson(Map<String, dynamic> json) =>
    HomeworkDetailModel(
      id: json['id'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      subjectName: json['subjectName'] as String?,
      gradeName: json['gradeName'] as String?,
      startDate: json['startDate'] == null
          ? null
          : DateTime.parse(json['startDate'] as String),
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
      status: json['status'] as String?,
      progress: (json['progress'] as num?)?.toDouble(),
      totalStudents: (json['totalStudents'] as num?)?.toInt(),
      courses: (json['courses'] as List<dynamic>?)
          ?.map((e) => HomeworkCourseModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      image: json['image'] as String?,
    );

Map<String, dynamic> _$HomeworkDetailModelToJson(
  HomeworkDetailModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'subjectName': instance.subjectName,
  'gradeName': instance.gradeName,
  'startDate': instance.startDate?.toIso8601String(),
  'endDate': instance.endDate?.toIso8601String(),
  'status': instance.status,
  'progress': instance.progress,
  'totalStudents': instance.totalStudents,
  'courses': instance.courses,
  'image': instance.image,
};
