// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'homework_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HomeworkListResponse _$HomeworkListResponseFromJson(
  Map<String, dynamic> json,
) => HomeworkListResponse(
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => HomeworkItemModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  page: (json['page'] as num?)?.toInt(),
  pageSize: (json['pageSize'] as num?)?.toInt(),
  totalCount: (json['totalCount'] as num?)?.toInt(),
  hasNextPage: json['hasNextPage'] as bool?,
  hasPreviousPage: json['hasPreviousPage'] as bool?,
  totalPages: (json['totalPages'] as num?)?.toInt(),
);

Map<String, dynamic> _$HomeworkListResponseToJson(
  HomeworkListResponse instance,
) => <String, dynamic>{
  'items': instance.items,
  'page': instance.page,
  'pageSize': instance.pageSize,
  'totalCount': instance.totalCount,
  'hasNextPage': instance.hasNextPage,
  'hasPreviousPage': instance.hasPreviousPage,
  'totalPages': instance.totalPages,
};
