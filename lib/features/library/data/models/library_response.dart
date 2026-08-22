import 'package:json_annotation/json_annotation.dart';
import '../../../subjects/data/model/subject_list_response.dart';

part 'library_response.g.dart';

@JsonSerializable(explicitToJson: true)
class LibraryResponse {
  final List<CourseGroup>? allCourses;
  final List<SubjectModel>? gradeCourses;
  final List<SubjectModel>? myCourses;
  final LibraryFilters? filters;

  LibraryResponse({
    this.allCourses,
    this.gradeCourses,
    this.myCourses,
    this.filters,
  });

  factory LibraryResponse.fromJson(Map<String, dynamic> json) =>
      _$LibraryResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LibraryResponseToJson(this);
}

@JsonSerializable(explicitToJson: true)
class CourseGroup {
  final String? gradeId;
  final String? gradeName;
  final String? educationTypeId;
  final String? educationTypeName;
  final List<SubjectModel>? subjects;

  CourseGroup({
    this.gradeId,
    this.gradeName,
    this.educationTypeId,
    this.educationTypeName,
    this.subjects,
  });

  factory CourseGroup.fromJson(Map<String, dynamic> json) =>
      _$CourseGroupFromJson(json);

  Map<String, dynamic> toJson() => _$CourseGroupToJson(this);
}

@JsonSerializable(explicitToJson: true)
class LibraryFilters {
  final List<FilterOption>? grades;
  final List<FilterOption>? terms;
  final List<FilterOption>? years;
  final List<DivisionOption>? educationSystems;
  final List<DivisionOption>? educationTypes;
  final List<DivisionOption>? divisions;
  LibraryFilters({
    this.grades,
    this.terms,
    this.years,
    this.educationSystems,
    this.educationTypes,
    this.divisions
  });

  factory LibraryFilters.fromJson(Map<String, dynamic> json) =>
      _$LibraryFiltersFromJson(json);

  Map<String, dynamic> toJson() => _$LibraryFiltersToJson(this);
}

@JsonSerializable()
class FilterOption {
  final String id;
  final String? name;

  @JsonKey(fromJson: _valueFromJson)
  final String? value;

  FilterOption({required this.id, this.name, this.value});

  static String? _valueFromJson(dynamic value) => value?.toString();

  factory FilterOption.fromJson(Map<String, dynamic> json) =>
      _$FilterOptionFromJson(json);

  Map<String, dynamic> toJson() => _$FilterOptionToJson(this);
}

@JsonSerializable(explicitToJson: true)
class DivisionOption {
  final String? id;
  final String? name;
  final String? value;
  final List<DivisionOption>? divisions;

  DivisionOption({this.id, this.name, this.value, this.divisions});

  factory DivisionOption.fromJson(Map<String, dynamic> json) =>
      _$DivisionOptionFromJson(json);

  Map<String, dynamic> toJson() => _$DivisionOptionToJson(this);
}

