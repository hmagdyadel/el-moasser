import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/networking/api_error_model.dart';

part 'complete_account_states.freezed.dart';

@Freezed()
class CompleteAccountStates<T> with _$CompleteAccountStates<T> {
  const factory CompleteAccountStates.initial() = Initial;

  const factory CompleteAccountStates.loading() = Loading;

  const factory CompleteAccountStates.loaded() = Loaded;

  const factory CompleteAccountStates.emptyInput() = Empty;

  const factory CompleteAccountStates.success(T data) = Success<T>;

  const factory CompleteAccountStates.error({required ApiErrorModel message}) =
      Error;
}
