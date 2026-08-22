import 'dart:io';
import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart';

part 'edit_homework_request.g.dart';

@JsonSerializable()
class EditHomeworkRequest {
  final String? courseId;
  final String name;
  final String description;
  @JsonKey(includeFromJson: false, includeToJson: false)
  final File? attachment;
  final String? startDate;
  final int numberOfDays;
  final bool isDraft;
  final bool isArchived;
  final bool isDeleted;

  EditHomeworkRequest({
    this.courseId,
    required this.name,
    required this.description,
    this.attachment,
    this.startDate,
    required this.numberOfDays,
    required this.isDraft,
    this.isArchived = false,
    this.isDeleted = false,
  });

  Map<String, dynamic> toJson() => _$EditHomeworkRequestToJson(this);

  factory EditHomeworkRequest.fromJson(Map<String, dynamic> json) =>
      _$EditHomeworkRequestFromJson(json);

  Future<FormData> toFormData() async {
    final formData = FormData();
    if (courseId != null) {
      formData.fields.add(MapEntry('courseId', courseId!));
    }
    formData.fields.add(MapEntry('name', name));
    formData.fields.add(MapEntry('description', description));
    if (startDate != null) {
      formData.fields.add(MapEntry('startDate', startDate!));
    }
    formData.fields.add(MapEntry('numberOfDays', numberOfDays.toString()));
    formData.fields.add(MapEntry('isDraft', isDraft.toString()));
    formData.fields.add(MapEntry('isArchived', isArchived.toString()));
    formData.fields.add(MapEntry('isDeleted', isDeleted.toString()));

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
