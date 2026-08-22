import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../data/repos/student_courses_repo.dart';
import 'student_assignments_state.dart';

class StudentAssignmentsCubit extends Cubit<StudentAssignmentsState> {
  final StudentCoursesRepo _repo;

  StudentAssignmentsCubit(this._repo) : super(const StudentAssignmentsState.initial());

  Future<void> getStudentAssignments(String courseId) async {
    emit(const StudentAssignmentsState.loading());
    final response = await _repo.getStudentAssignments(courseId);
    response.when(
      success: (data) {
        final list = data?.assignments ?? [];
        if (list.isEmpty) {
          emit(const StudentAssignmentsState.empty());
        } else {
          emit(StudentAssignmentsState.success(list));
        }
      },
      failure: (error) {
        emit(StudentAssignmentsState.error(message: error.displayMessage));
      },
    );
  }

  Future<void> respondToAssignment({
    required String assignmentId,
    required String reply,
    String? attachmentPath,
  }) async {
    emit(const StudentAssignmentsState.loading());

    final formMap = <String, dynamic>{
      'reply': reply,
    };

    if (attachmentPath != null) {
      formMap['attachment'] = await MultipartFile.fromFile(
        attachmentPath,
        filename: attachmentPath.split('/').last.split('\\').last,
      );
    }

    final formData = FormData.fromMap(formMap);

    final response = await _repo.respondToAssignment(assignmentId, formData);
    response.when(
      success: (_) {
        emit(const StudentAssignmentsState.submitSuccess());
      },
      failure: (error) {
        emit(StudentAssignmentsState.error(message: error.displayMessage));
      },
    );
  }
}
