// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LibraryResponse _$LibraryResponseFromJson(Map<String, dynamic> json) =>
    LibraryResponse(
      allCourses: (json['allCourses'] as List<dynamic>?)
          ?.map((e) => CourseGroup.fromJson(e as Map<String, dynamic>))
          .toList(),
      gradeCourses: (json['gradeCourses'] as List<dynamic>?)
          ?.map((e) => SubjectModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      myCourses: (json['myCourses'] as List<dynamic>?)
          ?.map((e) => SubjectModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      filters: json['filters'] == null
          ? null
          : LibraryFilters.fromJson(json['filters'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LibraryResponseToJson(LibraryResponse instance) =>
    <String, dynamic>{
      'allCourses': instance.allCourses?.map((e) => e.toJson()).toList(),
      'gradeCourses': instance.gradeCourses?.map((e) => e.toJson()).toList(),
      'myCourses': instance.myCourses?.map((e) => e.toJson()).toList(),
      'filters': instance.filters?.toJson(),
    };

CourseGroup _$CourseGroupFromJson(Map<String, dynamic> json) => CourseGroup(
  gradeId: json['gradeId'] as String?,
  gradeName: json['gradeName'] as String?,
  educationTypeId: json['educationTypeId'] as String?,
  educationTypeName: json['educationTypeName'] as String?,
  subjects: (json['subjects'] as List<dynamic>?)
      ?.map((e) => SubjectModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CourseGroupToJson(CourseGroup instance) =>
    <String, dynamic>{
      'gradeId': instance.gradeId,
      'gradeName': instance.gradeName,
      'educationTypeId': instance.educationTypeId,
      'educationTypeName': instance.educationTypeName,
      'subjects': instance.subjects?.map((e) => e.toJson()).toList(),
    };

LibraryFilters _$LibraryFiltersFromJson(Map<String, dynamic> json) =>
    LibraryFilters(
      grades: (json['grades'] as List<dynamic>?)
          ?.map((e) => FilterOption.fromJson(e as Map<String, dynamic>))
          .toList(),
      terms: (json['terms'] as List<dynamic>?)
          ?.map((e) => FilterOption.fromJson(e as Map<String, dynamic>))
          .toList(),
      years: (json['years'] as List<dynamic>?)
          ?.map((e) => FilterOption.fromJson(e as Map<String, dynamic>))
          .toList(),
      educationSystems: (json['educationSystems'] as List<dynamic>?)
          ?.map((e) => DivisionOption.fromJson(e as Map<String, dynamic>))
          .toList(),
      educationTypes: (json['educationTypes'] as List<dynamic>?)
          ?.map((e) => DivisionOption.fromJson(e as Map<String, dynamic>))
          .toList(),
      divisions: (json['divisions'] as List<dynamic>?)
          ?.map((e) => DivisionOption.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LibraryFiltersToJson(
  LibraryFilters instance,
) => <String, dynamic>{
  'grades': instance.grades?.map((e) => e.toJson()).toList(),
  'terms': instance.terms?.map((e) => e.toJson()).toList(),
  'years': instance.years?.map((e) => e.toJson()).toList(),
  'educationSystems': instance.educationSystems
      ?.map((e) => e.toJson())
      .toList(),
  'educationTypes': instance.educationTypes?.map((e) => e.toJson()).toList(),
  'divisions': instance.divisions?.map((e) => e.toJson()).toList(),
};

FilterOption _$FilterOptionFromJson(Map<String, dynamic> json) => FilterOption(
  id: json['id'] as String,
  name: json['name'] as String?,
  value: FilterOption._valueFromJson(json['value']),
);

Map<String, dynamic> _$FilterOptionToJson(FilterOption instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'value': instance.value,
    };

DivisionOption _$DivisionOptionFromJson(Map<String, dynamic> json) =>
    DivisionOption(
      id: json['id'] as String?,
      name: json['name'] as String?,
      value: json['value'] as String?,
      divisions: (json['divisions'] as List<dynamic>?)
          ?.map((e) => DivisionOption.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DivisionOptionToJson(DivisionOption instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'value': instance.value,
      'divisions': instance.divisions?.map((e) => e.toJson()).toList(),
    };
