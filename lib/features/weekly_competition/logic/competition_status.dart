import 'package:freezed_annotation/freezed_annotation.dart';

import '../data/models/gift_subject_response.dart';

part 'competition_status.freezed.dart';

@Freezed()
class CompetitionStatus<T> with _$CompetitionStatus<T> {
  const factory CompetitionStatus.initial() = _Initial;
  const factory CompetitionStatus.loading() = Loading;
  const factory CompetitionStatus.empty() = Empty;
  const factory CompetitionStatus.success(T data) = Success<T>;
  const factory CompetitionStatus.error({required String message}) = Error;
  const factory CompetitionStatus.claimSuccess() = ClaimSuccess;
  const factory CompetitionStatus.claimSuccessWithSubjects(
      GiftSubjectResponse subjects) = ClaimSuccessWithSubjects;
  const factory CompetitionStatus.redeemLoading() = RedeemLoading;
  const factory CompetitionStatus.redeemSuccess() = RedeemSuccess;
  const factory CompetitionStatus.redeemError({required String message}) = RedeemError;
}



