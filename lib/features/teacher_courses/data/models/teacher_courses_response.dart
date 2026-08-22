import 'package:el_moasser_app/features/teacher_courses/data/models/teacher_courses.dart';
import 'package:json_annotation/json_annotation.dart';

part 'teacher_courses_response.g.dart';

@JsonSerializable()
class TeacherCoursesResponse {
  List<TeacherCoursesModel>? currentCourseList;
  List<TeacherCoursesModel>? archivedCoursesList;

  TeacherCoursesResponse({
     this.currentCourseList,
     this.archivedCoursesList,


  });

  factory TeacherCoursesResponse.fromJson(Map<String, dynamic> json) =>
      _$TeacherCoursesResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TeacherCoursesResponseToJson(this);
}
