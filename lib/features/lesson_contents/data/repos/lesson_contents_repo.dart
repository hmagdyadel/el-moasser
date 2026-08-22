import 'package:el_moasser_app/features/lesson_contents/data/models/lesson_contents_response.dart';

import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';

class LessonContentsRepo extends BaseRepository {
  final ApiService _apiService;

  LessonContentsRepo(this._apiService);

  Future<ApiResult<List<LearningObjectModel>>> getLearningObject(
    String nodeId,
  ) async {
    return await safeApiCall(() => _apiService.getLearningObject(nodeId));
  }

  Future<ApiResult<bool>> bookmarkItem(String learningObjectId) async {
    return safeApiCall(() => _apiService.bookmarkItem({
      'learningObjectId': learningObjectId,
    }));
  }
}
