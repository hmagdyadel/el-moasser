import 'package:el_moasser_app/core/networking/api_service.dart';
import 'package:el_moasser_app/core/networking/api_error_handler.dart';
import 'package:el_moasser_app/core/networking/api_result.dart';
import 'package:el_moasser_app/core/networking/api_error_model.dart';
import 'package:el_moasser_app/core/networking/safe_call.dart';
import 'package:el_moasser_app/features/lesson_contents/data/models/lesson_contents_response.dart';
import 'package:dio/dio.dart';

import '../models/learning_object_model.dart';

class LosLibraryRepo extends BaseRepository {
  final ApiService _apiService;

  LosLibraryRepo(this._apiService);

  /// Fetches the full [LearningObjectModel] for a learning object by id.
  /// Used before navigation so the player gets complete data (chapters, seek
  /// settings, resume position) that the paginated list payload omits.
  Future<ApiResult<LearningObjectModel>> getLoData(String id) {
    return safeApiCall(() => _apiService.getLoData(id));
  }

  Future<ApiResult<LOSLibraryResponse>> getLearningObjects({
    int pageNumber = 1,
    int pageSize = 20,
    String? termId,
    String? gradeId,
    String? subjectId,
    String? typeId,
    String? search,
  }) async {
    try {
      final response = await _apiService.getLearningObjects(
        pageNumber,
        pageSize,
        termId,
        gradeId,
        subjectId,
        typeId,
        search,
      );

      return ApiResult.success(data: response);
    } catch (error) {
      if (error is DioException) {
        return ApiResult.failure(ErrorHandler.handle(error).apiErrorModel);
      } else {
        return ApiResult.failure(ApiErrorModel(errorMessage: error.toString()));
      }
    }
  }
}
