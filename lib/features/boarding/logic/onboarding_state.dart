import 'package:freezed_annotation/freezed_annotation.dart';
part  'onboarding_state.freezed.dart';

@Freezed()
class OnboardingState<T> with _$OnboardingState<T> {
  const factory OnboardingState.initial() = _Initial;
  const factory OnboardingState.loading() = Loading;
  const factory OnboardingState.loaded() = Loaded;
  const factory OnboardingState.success(T data)=Success<T>;
  const factory OnboardingState.error({required String message}) = Error;
}
