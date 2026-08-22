import 'package:dio/dio.dart';

import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../../../lesson_contents/data/models/lesson_contents_response.dart';
import '../model/bookmarks_response.dart';

class BookmarksRepo extends BaseRepository {
  final ApiService _apiService;

  BookmarksRepo(this._apiService);

  Future<ApiResult<BookmarksResponse>> getBookmarks() async {
    try {
      return await safeApiCall(() => _apiService.getBookmarks());
    } catch (e) {
      if (e is DioException) {
        final errorHandler = ErrorHandler.handle(e);
        return ApiResult.failure(errorHandler.apiErrorModel);
      }
      return ApiResult.failure(DataSource.unknown.getResponse());
    }
  }

  Future<bool> toggleBookmark(String learningObjectId) async {
    try {
      final result = await safeApiCall(
        () => _apiService.bookmarkItem({'learningObjectId': learningObjectId}),
      );
      return result.when(success: (_) => true, failure: (_) => false);
    } catch (_) {
      return false;
    }
  }

  Future<ApiResult<LearningObjectModel>> getLoData(String id) async {
    try {
      return await safeApiCall(() => _apiService.getLoData(id));
    } catch (e) {
      if (e is DioException) {
        final errorHandler = ErrorHandler.handle(e);
        return ApiResult.failure(errorHandler.apiErrorModel);
      }
      return ApiResult.failure(DataSource.unknown.getResponse());
    }
  }
}
