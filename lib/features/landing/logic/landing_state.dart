import 'package:freezed_annotation/freezed_annotation.dart';

part 'landing_state.freezed.dart';

@freezed
class LandingState<T> with _$LandingState<T> {
  const factory LandingState.initial() = _Initial;

  const factory LandingState.loading() = Loading;

  const factory LandingState.loaded() = Loaded;

  const factory LandingState.success(T data) = Success<T>;

  const factory LandingState.error({required String message}) = Error;
}
