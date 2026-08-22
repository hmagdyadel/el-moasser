// import 'package:json_annotation/json_annotation.dart';
// import '../../../exams/data/model/exams_response.dart';
//
// part 'exam_contents_response.g.dart';
//
// @JsonSerializable()
// class ExamContentsResponse {
//   final bool? status;
//   final String? message;
//   final List<ExamWithQuestions>? data;
//
//   ExamContentsResponse({
//     this.status,
//     this.message,
//     this.data,
//   });
//
//   factory ExamContentsResponse.fromJson(Map<String, dynamic> json) => _$ExamContentsResponseFromJson(json);
//
//   Map<String, dynamic> toJson() => _$ExamContentsResponseToJson(this);
// }
//
// @JsonSerializable()
// class ExamWithQuestions {
//   final int? uid;
//   final String? lang;
//
//   @JsonKey(name: 'exam_title')
//   final String? examTitle;
//
//
//   @JsonKey(name: 'exam_type')
//   final String? examType;
//
//   @JsonKey(name: 'subject_info_id')
//   final int? subjectInfoId;
//
//   final int? free;
//   final List<ExamsQuestion>? questions;
//   final bool? subscriber;
//
//   ExamWithQuestions({
//     this.uid,
//     this.lang,
//     this.examTitle,
//     this.examType,
//     this.subjectInfoId,
//     this.free,
//     this.questions,
//     this.subscriber,
//
//   });
//
//   factory ExamWithQuestions.fromJson(Map<String, dynamic> json) => _$ExamWithQuestionsFromJson(json);
//
//   Map<String, dynamic> toJson() => _$ExamWithQuestionsToJson(this);
// }
