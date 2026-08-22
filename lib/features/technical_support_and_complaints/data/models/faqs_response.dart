import 'package:json_annotation/json_annotation.dart';

part 'faqs_response.g.dart';

@JsonSerializable()
class FaqsResponse {
  String? id;
  String? questionAr;
  String? questionEn  ;
  String? answerAr;
  String? answerEn;



  FaqsResponse({
    this.id,
    this.questionAr,
    this.questionEn,
    this.answerAr,
    this.answerEn,
  });

  factory FaqsResponse.fromJson(Map<String, dynamic> json) =>
      _$FaqsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FaqsResponseToJson(this);


}
// faqs_response.dart

extension FaqsResponseLocalized on FaqsResponse {
  String question(String languageCode) =>
      languageCode == 'ar' ? (questionAr ?? '') : (questionEn ?? '');

  String answer(String languageCode) =>
      languageCode == 'ar' ? (answerAr ?? '') : (answerEn ?? '');
}