import 'package:el_moasser_app/core/networking/api_error_model.dart';
import 'package:el_moasser_app/core/networking/api_result.dart';
import 'package:el_moasser_app/features/slider/domain/entities/slider_entity.dart';
import 'package:el_moasser_app/features/slider/domain/repositories/slider_repository.dart';
import 'package:el_moasser_app/features/slider/domain/usecases/get_public_sliders.dart';
import 'package:flutter_test/flutter_test.dart';

/// Fake repository for testing the use case in isolation.
class FakeSliderRepository implements SliderRepository {
  ApiResult<List<SliderEntity>> result;

  FakeSliderRepository(this.result);

  @override
  Future<ApiResult<List<SliderEntity>>> getPublicSliders() async => result;
}

void main() {
  group('GetPublicSlidersUseCase', () {
    const slider = SliderEntity(
      id: '1',
      title: 'Discount',
      image: 'https://example.com/img.png',
      type: 'link',
      subtitle: '50% off',
      offer: '50',
      backGroundColor: '#FF0000',
      isExternal: 0,
      link: 'https://example.com/target',
      loId: 'lo-1',
    );

    test('returns success with sliders when repository succeeds', () async {
      final repo = FakeSliderRepository(
        const ApiResult.success(data: [slider]),
      );
      final useCase = GetPublicSlidersUseCase(repo);

      final result = await useCase();

      result.when(
        success: (data) {
          expect(data, isNotNull);
          expect(data!.length, 1);
          expect(data.first.id, '1');
          expect(data.first.title, 'Discount');
          expect(data.first.link, 'https://example.com/target');
        },
        failure: (error) {
          fail('Expected success but got failure: ${error.errorMessage}');
        },
      );
    });

    test('returns success with empty list when repository returns empty',
        () async {
      final repo = FakeSliderRepository(
        const ApiResult.success(data: <SliderEntity>[]),
      );
      final useCase = GetPublicSlidersUseCase(repo);

      final result = await useCase();

      result.when(
        success: (data) {
          expect(data, isNotNull);
          expect(data, isEmpty);
        },
        failure: (error) {
          fail('Expected success but got failure: ${error.errorMessage}');
        },
      );
    });

    test('returns failure when repository fails', () async {
      final repo = FakeSliderRepository(
        ApiResult.failure(
          ApiErrorModel(errorMessage: 'Network error', status: 500),
        ),
      );
      final useCase = GetPublicSlidersUseCase(repo);

      final result = await useCase();

      result.when(
        success: (data) {
          fail('Expected failure but got success');
        },
        failure: (error) {
          expect(error.errorMessage, 'Network error');
          expect(error.status, 500);
        },
      );
    });

    test(
        'returns failure with null error message when repository fails without message',
        () async {
      final repo = FakeSliderRepository(
        ApiResult.failure(ApiErrorModel()),
      );
      final useCase = GetPublicSlidersUseCase(repo);

      final result = await useCase();

      result.when(
        success: (data) {
          fail('Expected failure but got success');
        },
        failure: (error) {
          expect(error.errorMessage, isNull);
        },
      );
    });
  });
}