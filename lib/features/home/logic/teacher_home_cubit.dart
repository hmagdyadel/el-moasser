import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/networking/api_result.dart';
import '../data/models/teacher_home_stats_model.dart';
import '../data/repos/teacher_home_repo.dart';
import 'teacher_home_states.dart';

class TeacherHomeCubit extends Cubit<TeacherHomeStates> {
  final TeacherHomeRepo _repo;
  TeacherHomeCubit(this._repo) : super(const TeacherHomeStates.initial());

  TeacherHomeStatsModel? statsModel;

  Future<void> getTeacherHomeStatistics() async {
    emit(const TeacherHomeStates.loading());
    final response = await _repo.getTeacherHomeStatistics();
    
    response.when(
      success: (data) {
        statsModel = data;
        emit(TeacherHomeStates.success(data));
      },
      failure: (error) {
        emit(TeacherHomeStates.error(error.errorMessage ?? 'Unknown error'));
      },
    );
  }
}
