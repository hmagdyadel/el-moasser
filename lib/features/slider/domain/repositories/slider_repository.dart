import 'package:el_moasser_app/core/networking/api_result.dart';

import '../entities/slider_entity.dart';

/// Contract for fetching slider data.
///
/// The presentation layer depends on this abstraction, not on any
/// concrete data-source implementation, following the Dependency
/// Inversion Principle of Clean Architecture.
abstract interface class SliderRepository {
  Future<ApiResult<List<SliderEntity>>> getPublicSliders();
}