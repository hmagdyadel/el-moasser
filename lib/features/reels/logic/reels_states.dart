import 'package:el_moasser_app/core/networking/api_error_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'reels_states.freezed.dart';

@Freezed()
class ReelsStatus<T> with _$ReelsStatus<T> {
  const factory ReelsStatus.initial() = ReelsInitial;

  const factory ReelsStatus.loading() = ReelsLoading;
  const factory ReelsStatus.empty() = ReelsEmpty;

  const factory ReelsStatus.loadingMore() = ReelsLoadingMore;

  const factory ReelsStatus.error({required ApiErrorModel error}) = ReelsError;

  const factory ReelsStatus.success(T data) = ReelsSuccess<T>;

}
