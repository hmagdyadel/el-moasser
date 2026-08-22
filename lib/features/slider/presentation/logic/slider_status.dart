import 'package:freezed_annotation/freezed_annotation.dart';

part 'slider_status.freezed.dart';

@Freezed()
class SliderStatus<T> with _$SliderStatus<T> {
  const factory SliderStatus.initial() = _Initial;
  const factory SliderStatus.loading() = Loading;
  const factory SliderStatus.empty() = Empty;
  const factory SliderStatus.success(T data) = Success<T>;
  const factory SliderStatus.error({required String message}) = Error;
}