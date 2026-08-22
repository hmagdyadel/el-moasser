import 'package:el_moasser_app/core/networking/api_result.dart';
import 'package:el_moasser_app/core/networking/safe_call.dart';

import '../../domain/entities/slider_entity.dart';
import '../../domain/repositories/slider_repository.dart';
import '../datasources/slider_remote_data_source.dart';
import '../models/slider_model.dart';

/// Concrete implementation of [SliderRepository].
///
/// This bridges the domain layer and the data layer: it uses
/// [SliderRemoteDataSource] to fetch DTOs, then maps them to
/// pure domain entities before returning them to the caller.
class SliderRepositoryImpl extends BaseRepository implements SliderRepository {
  final SliderRemoteDataSource _remoteDataSource;

  SliderRepositoryImpl(this._remoteDataSource);

  @override
  Future<ApiResult<List<SliderEntity>>> getPublicSliders() async {
    return safeApiCall<List<SliderModel>>(
      _remoteDataSource.getPublicSliders,
    ).then(
      (result) => result.when(
        success: (data) => ApiResult.success(
          data: data?.map((dto) => dto.toEntity()).toList(),
        ),
        failure: (error) => ApiResult.failure(error),
      ),
    );
  }
}