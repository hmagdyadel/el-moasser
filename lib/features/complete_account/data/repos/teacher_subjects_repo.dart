import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../model/stage_model.dart';
import '../model/teacher_track_model.dart';
import '../model/teacher_subject_model.dart';

class TeacherSubjectsRepo extends BaseRepository {
  final ApiService _apiService;

  TeacherSubjectsRepo(this._apiService);

  Future<ApiResult<List<StageModel>>> getStages() async {
    return safeApiCall(() => _apiService.getStages("stage"));
  }

  Future<ApiResult<List<TeacherTrackModel>>> getTracks(String stageId) async {
    return safeApiCall(() => _apiService.getTracks(stageId));
  }

  Future<ApiResult<bool>> saveTeacherSubjects(
      List<TeacherSubjectModel> subjects) async {
    return safeApiCall(() => _apiService.saveTeacherSubjects({
          'subjects': subjects.map((e) => e.toJson()).toList(),
        }));
  }
}
