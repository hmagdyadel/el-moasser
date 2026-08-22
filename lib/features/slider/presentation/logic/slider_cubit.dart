import 'package:el_moasser_app/core/networking/api_result.dart';
import 'package:el_moasser_app/features/slider/domain/entities/slider_entity.dart';
import 'package:el_moasser_app/features/slider/domain/usecases/get_public_sliders.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'slider_status.dart';

class SliderCubit extends Cubit<SliderStatus<List<SliderEntity>>> {
  final GetPublicSlidersUseCase _getPublicSliders;

  SliderCubit(this._getPublicSliders) : super(SliderStatus.initial());

  Future<void> getPublicSliders() async {
    emit(const SliderStatus.loading());

    try {
      final response = await _getPublicSliders();
      response.when(
        success: (data) {
          final sliders = data ?? const <SliderEntity>[];
          emit(
            sliders.isEmpty
                ? const SliderStatus.empty()
                : SliderStatus.success(sliders),
          );
        },
        failure: (error) {
          emit(SliderStatus.error(message: error.errorMessage ?? ""));
        },
      );
    } catch (e) {
      emit(SliderStatus.error(message: e.toString()));
    }
  }
}