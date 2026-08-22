import 'package:el_moasser_app/core/networking/api_response_model.dart';
import 'package:el_moasser_app/core/networking/api_service.dart';

import '../models/slider_model.dart';

/// Responsible for fetching slider data from a remote API.
///
/// This is the only place aware of `ApiService` and the actual network
/// protocol. It returns raw DTOs wrapped in an [ApiResponse]; any
/// translation to domain entities happens in the repository implementation.
class SliderRemoteDataSource {
  final ApiService _apiService;

  SliderRemoteDataSource(this._apiService);

  Future<ApiResponse<List<SliderModel>>> getPublicSliders() {
    return _apiService.getSliders();
  }
}