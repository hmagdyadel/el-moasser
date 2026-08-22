import 'dart:io';
import '../../features/teacher_homework/data/model/homework_model.dart';
import '../../features/teacher_courses/data/models/teacher_courses.dart';
import '../../features/teacher_exam/data/model/exams_response.dart';

class ExamDetailsArgs {
  final ExamModel exam;
  final TeacherCoursesModel? course;
  final bool isArchived;

  ExamDetailsArgs({required this.exam, this.course, this.isArchived = false});
}

class EditHomeworkArgs {
  final HomeworkItemModel homeworkDetails;
  final bool editAllCourses;
  final List<TeacherCoursesModel> initialCourses;

  EditHomeworkArgs({required this.homeworkDetails, required this.editAllCourses, required this.initialCourses});
}

class SendHomeworkArgs {
  final bool isEditMode;
  final bool isResendMode;
  // Common fields
  final String name;
  final String description;
  final File? attachment;
  
  // For Create mode
  final List<String> courseIds;
  
  // For Edit mode
  final String? assignmentId;
  final String? singleCourseId; 
  
  final int? numberOfDays;

  SendHomeworkArgs({
    required this.isEditMode,
    this.isResendMode = false,
    required this.name,
    required this.description,
    this.attachment,
    this.assignmentId,
    this.courseIds = const [],
    this.singleCourseId,
    this.numberOfDays,
  });
}

class ResendHomeworkArgs {
  final HomeworkItemModel homeworkDetails;
  final List<TeacherCoursesModel> initialCourses;

  ResendHomeworkArgs({required this.homeworkDetails, required this.initialCourses});
}

class EditExamArgs {
  final ExamModel exam;
  final TeacherCoursesModel? course;

  EditExamArgs({required this.exam, this.course});
}

class ResendExamArgs {
  final ExamModel exam;

  ResendExamArgs({required this.exam});
}
