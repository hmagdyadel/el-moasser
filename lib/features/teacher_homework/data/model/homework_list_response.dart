import 'package:json_annotation/json_annotation.dart';
import 'homework_model.dart';

part 'homework_list_response.g.dart';

@JsonSerializable()
class HomeworkListResponse {
  final List<HomeworkItemModel>? items;
  final int? page;
  final int? pageSize;
  final int? totalCount;
  final bool? hasNextPage;
  final bool? hasPreviousPage;
  final int? totalPages;

  HomeworkListResponse({
    this.items,
    this.page,
    this.pageSize,
    this.totalCount,
    this.hasNextPage,
    this.hasPreviousPage,
    this.totalPages,
  });

  factory HomeworkListResponse.fromJson(Map<String, dynamic> json) =>
      _$HomeworkListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$HomeworkListResponseToJson(this);
}
