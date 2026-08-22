import 'package:freezed_annotation/freezed_annotation.dart';
import '../../login/data/models/login_response.dart';
import '../data/models/gamification_model.dart';

part 'profile_state.freezed.dart';

@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState.initial() = _Initial;

  const factory ProfileState.loading() = LoadingProfile;

  // Stable idle state with all data
  const factory ProfileState.idle({
    required UserDataModel? userData,
    required GamificationModel? gamification,
  }) = IdleProfile;

  const factory ProfileState.error({
    required String message,
    int? errorCode,
  }) = ErrorProfile;

  const factory ProfileState.applyReferralCodeSuccess() = ApplyReferralCodeSuccess;
  const factory ProfileState.applyReferralCodeError({
    required String message,
  }) = ApplyReferralCodeError;
  const factory ProfileState.applyReferralCodeLoading() = ApplyReferralCodeLoading;
}