import 'package:freezed_annotation/freezed_annotation.dart';

part 'share_rate_item_states.freezed.dart';

@Freezed()
class ShareRateItemStates<T> with _$ShareRateItemStates<T> {
  const factory ShareRateItemStates.initial() = Initial;

  const factory ShareRateItemStates.loading() = Loading;

  const factory ShareRateItemStates.emptyInput() = EmptyInput;

  const factory ShareRateItemStates.success() = Success;

  const factory ShareRateItemStates.error({required String message}) = Error;
}
