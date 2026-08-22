import '../../../../../../core/networking/api_result.dart';
import '../../../../../../core/networking/api_service.dart';
import '../../../../../../core/networking/safe_call.dart';
import '../models/library_response.dart';

class LibraryRepo extends BaseRepository {
  final ApiService _apiService;

  LibraryRepo(this._apiService);

  Future<ApiResult<LibraryResponse>> getLibraryContent() async {
    return await safeApiCall(() => _apiService.getLibraryContent());
  }
}
