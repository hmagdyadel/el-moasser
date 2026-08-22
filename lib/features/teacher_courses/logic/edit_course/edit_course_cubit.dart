import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../data/repos/teacher_courses_main_repo.dart';
import 'edit_course_states.dart';

class EditCourseCubit extends Cubit<EditCourseStates> {
  final TeacherCoursesMainRepo _repo;

  EditCourseCubit(this._repo) : super(const EditCourseStates.initial());

  Future<void> updateCourse({
    required String courseId,
    required String name,
    required String endDate,
    required bool isArchived,
    String? startDate,
  }) async {
    emit(const EditCourseStates.loading());
    final response = await _repo.updateCourse(
      courseId: courseId,
      name: name,
      endDate: endDate,
      isArchived: isArchived,
      startDate: startDate,
    );

    response.when(
      success: (_) => emit(const EditCourseStates.success()),
      failure: (error) => emit(EditCourseStates.error(message: error.errorMessage ?? '')),
    );
  }

  Future<void> archiveCourse({
    required String courseId,
    required bool isArchived,
  }) async {
    emit(const EditCourseStates.loading());
    final response = await _repo.archiveCourse(
      courseId: courseId,
      isArchived: isArchived,
    );

    response.when(
      success: (_) => emit(const EditCourseStates.success()),
      failure: (error) => emit(EditCourseStates.error(message: error.errorMessage ?? '')),
    );
  }

  Future<void> deleteCourse(String courseId) async {
    emit(const EditCourseStates.loading());
    final response = await _repo.deleteCourse(courseId);
    response.when(
      success: (_) => emit(const EditCourseStates.success()),
      failure: (error) => emit(EditCourseStates.error(message: error.errorMessage ?? '')),
    );
  }
}
