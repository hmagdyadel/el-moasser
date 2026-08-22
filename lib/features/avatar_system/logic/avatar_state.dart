import 'package:freezed_annotation/freezed_annotation.dart';
part  'avatar_state.freezed.dart';

@Freezed()
class AvatarState<T> with _$AvatarState<T> {
  const factory AvatarState.initial() = _InitialAvatarState;
  const factory AvatarState.loading() = LoadingAvatarState;
  const factory AvatarState.loaded() = LoadedAvatarState;
  const factory AvatarState.success(T data)=SuccessAvatarState<T>;
  const factory AvatarState.error({required String message}) = ErrorAvatarState;
}
