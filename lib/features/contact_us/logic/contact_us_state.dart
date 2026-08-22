import 'package:freezed_annotation/freezed_annotation.dart';

import '../data/models/contact_us_response.dart';


part 'contact_us_state.freezed.dart';

@Freezed()
class ContactUsState
    with _$ContactUsState {
  const factory ContactUsState.initial() = Initial;

  const factory ContactUsState.loading() = Loading;

  const factory ContactUsState.emptyInput() = EmptyInput;

  const factory ContactUsState.success(ContactUsResponse contactUsResponse) = _Success;

  const factory ContactUsState.error({required String message}) = _Error;

}
