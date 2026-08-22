import 'package:el_moasser_app/core/networking/api_result.dart';

import '../entities/slider_entity.dart';
import '../repositories/slider_repository.dart';

/// Use case that orchestrates fetching public sliders.
///
/// This sits in the domain layer between the presentation (cubit)
/// and the repository abstraction. It holds the business rules for
/// what "get public sliders" means, while remaining agnostic to where
/// the data actually comes from.
class GetPublicSlidersUseCase {
  final SliderRepository _repository;

  GetPublicSlidersUseCase(this._repository);

  Future<ApiResult<List<SliderEntity>>> call() {
    return _repository.getPublicSliders();
  }
}