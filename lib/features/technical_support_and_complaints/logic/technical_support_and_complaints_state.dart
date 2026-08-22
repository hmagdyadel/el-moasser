import 'package:freezed_annotation/freezed_annotation.dart';

import '../data/models/faqs_response.dart';

part 'technical_support_and_complaints_state.freezed.dart';

@Freezed()
class TechnicalSupportAndComplaintsState
    with _$TechnicalSupportAndComplaintsState {
  const factory TechnicalSupportAndComplaintsState.initial() = Initial;

  const factory TechnicalSupportAndComplaintsState.loading() = Loading;

  const factory TechnicalSupportAndComplaintsState.emptyInput() = EmptyInput;

  const factory TechnicalSupportAndComplaintsState.success(List<FaqsResponse> faqs) = _Success;

  const factory TechnicalSupportAndComplaintsState.error({required String message}) = _Error;

}
