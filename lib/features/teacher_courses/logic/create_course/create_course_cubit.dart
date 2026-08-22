import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../../data/repos/teacher_courses_main_repo.dart';
import 'create_course_states.dart';

class CreateCourseCubit extends Cubit<CreateCourseStates> {
  final TeacherCoursesMainRepo _repo;

  CreateCourseCubit(this._repo) : super(const CreateCourseStates.initial());

  Future<void> createCourse({
    required String name,
    required String subjectId,
    required String startDate,
    required String endDate,
  }) async {
    emit(const CreateCourseStates.loading());
    final response = await _repo.createCourse(
      name: name,
      subjectId: subjectId,
      startDate: startDate,
      endDate: endDate,
    );

    response.when(
      success: (_) => emit(const CreateCourseStates.success()),
      failure: (error) => emit(CreateCourseStates.error(message: error.errorMessage ?? '')),
    );
  }
}
