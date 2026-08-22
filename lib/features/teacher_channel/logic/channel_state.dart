import 'package:freezed_annotation/freezed_annotation.dart';

part 'channel_state.freezed.dart';

@Freezed()
class ChannelStates<T> with _$ChannelStates<T> {
  const factory ChannelStates.initial() = InitialChannel;
  const factory ChannelStates.loading() = LoadingChannel;
  const factory ChannelStates.loadingSendingMessage() = LoadingSendingMessage;
  const factory ChannelStates.loaded() = LoadedChannel;
  const factory ChannelStates.success(T data) = SuccessChannel<T>;
  const factory ChannelStates.error({required String message}) = ErrorChannel;
}
