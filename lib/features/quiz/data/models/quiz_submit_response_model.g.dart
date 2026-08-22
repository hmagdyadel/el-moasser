// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_submit_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuizSubmitResponseModel _$QuizSubmitResponseModelFromJson(
  Map<String, dynamic> json,
) => QuizSubmitResponseModel(
  correctCount:
      (QuizSubmitResponseModel._readCorrectCount(json, 'correctCount') as num?)
          ?.toInt(),
  correctQuestionIds: (json['correctQuestionIds'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  previousSolveAttempts: (json['lastAttempts'] as List<dynamic>?)
      ?.map(
        (e) => PreviousSolveAttemptsModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  incorrectCount:
      (QuizSubmitResponseModel._readIncorrectCount(json, 'incorrectCount')
              as num?)
          ?.toInt(),
  incorrectQuestionIds: (json['incorrectQuestionIds'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  maxDegree: (QuizSubmitResponseModel._readMaxDegree(json, 'maxDegree') as num?)
      ?.toInt(),
  userDegree:
      (QuizSubmitResponseModel._readUserDegree(json, 'userDegree') as num?)
          ?.toInt(),
);

Map<String, dynamic> _$QuizSubmitResponseModelToJson(
  QuizSubmitResponseModel instance,
) => <String, dynamic>{
  'correctCount': instance.correctCount,
  'incorrectCount': instance.incorrectCount,
  'correctQuestionIds': instance.correctQuestionIds,
  'incorrectQuestionIds': instance.incorrectQuestionIds,
  'userDegree': instance.userDegree,
  'maxDegree': instance.maxDegree,
  'lastAttempts': instance.previousSolveAttempts,
};

PreviousSolveAttemptsModel _$PreviousSolveAttemptsModelFromJson(
  Map<String, dynamic> json,
) => PreviousSolveAttemptsModel(
  solvedAt: json['solvedAt'] as String?,
  userDegree: (json['userDegree'] as num?)?.toInt(),
);

Map<String, dynamic> _$PreviousSolveAttemptsModelToJson(
  PreviousSolveAttemptsModel instance,
) => <String, dynamic>{
  'userDegree': instance.userDegree,
  'solvedAt': instance.solvedAt,
};
