import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/networking/api_error_model.dart';
part 'scan_subject_states.freezed.dart';

@Freezed()
class ScanSubjectStates<T> with _$ScanSubjectStates<T> {
  const factory ScanSubjectStates.initial() = ScanInitial;
  const factory ScanSubjectStates.loading() = ScanLoading;
  const factory ScanSubjectStates.success(T data) = ScanSuccess<T>;
  const factory ScanSubjectStates.error({required ApiErrorModel error}) = ScanError;
}
