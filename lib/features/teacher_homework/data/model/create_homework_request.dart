import 'dart:io';
import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart';

part 'create_homework_request.g.dart';

@JsonSerializable()
class CreateHomeworkRequest {
  final List<String> courseIds;
  final String name;
  final String description;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final File? attachment;
  final String? startDate;
  final int numberOfDays;
  final bool isDraft;

  CreateHomeworkRequest({
    required this.courseIds,
    required this.name,
    required this.description,
    this.attachment,
    this.startDate,
    required this.numberOfDays,
    required this.isDraft,
  });

  Map<String, dynamic> toJson() => _$CreateHomeworkRequestToJson(this);

  factory CreateHomeworkRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateHomeworkRequestFromJson(json);

  Future<FormData> toFormData() async {
    final formData = FormData();
    for (final id in courseIds) {
      formData.fields.add(MapEntry('courseIds', id));
    }
    formData.fields.add(MapEntry('name', name));
    formData.fields.add(MapEntry('description', description));
    if (startDate != null) {
      formData.fields.add(MapEntry('startDate', startDate!));
    }
    formData.fields.add(MapEntry('numberOfDays', numberOfDays.toString()));
    formData.fields.add(MapEntry('isDraft', isDraft.toString()));

    if (attachment != null) {
      formData.files.add(MapEntry(
        'attachment',
        await MultipartFile.fromFile(
          attachment!.path,
          filename: attachment!.path.split(Platform.pathSeparator).last,
        ),
      ));
    }

    return formData;
  }
}
