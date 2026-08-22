import 'package:dio/dio.dart';
import 'package:el_moasser_app/features/dictionary/data/models/dictionary_response.dart';

import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';

class DictionaryRepo extends BaseRepository {
  final ApiService _apiService;

  DictionaryRepo(this._apiService);

  Future<ApiResult<List<DictionaryDataModel>>> getDictionaryData(
    String referenceId,
  ) async {
    try {
      return await safeApiCall(
        () => _apiService.getDictionaryData(referenceId),
      );
    } catch (e) {
      if (e is DioException) {
        final errorHandler = ErrorHandler.handle(e);
        return ApiResult.failure(errorHandler.apiErrorModel);
      }
      return ApiResult.failure(DataSource.unknown.getResponse());
    }
  }
}
