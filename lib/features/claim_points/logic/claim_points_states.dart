import 'package:freezed_annotation/freezed_annotation.dart';


part 'claim_points_states.freezed.dart';

@freezed
class ClaimPointsStates<T> with _$ClaimPointsStates<T> {

  const factory ClaimPointsStates.initial() = Initial;

  const factory ClaimPointsStates.loading() = LoadingClaimPointsStates;


  const factory ClaimPointsStates.success(T data) = SuccessClaimPointsStates<T>;

  const factory ClaimPointsStates.error({required String message}) =
  ErrorClaimPointsStates;
}