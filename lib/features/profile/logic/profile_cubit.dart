import 'package:el_moasser_app/core/networking/api_result.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/helpers/user_utilities.dart';
import '../../../core/constants/app_enums.dart';
import '../../login/data/models/login_response.dart';
import '../data/models/gamification_model.dart';
import '../data/repos/profile_repo.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepo _profileRepo;

  ProfileCubit(this._profileRepo) : super(const ProfileState.initial());

  // Cache current data
  UserDataModel? _userData;
  GamificationModel? _gamification;
  GamificationModel? get cachedGamification => _gamification;

  // Combined refresh - call this from initState and when returning from screens
  Future<void> refreshAll({required bool callProfile}) async {
    emit(const ProfileState.loading());

    await Future.wait(callProfile?[_loadProfile(), _loadGamification()]:[_loadGamification()]);

    // Emit stable idle state with all data
    emit(ProfileState.idle(userData: _userData, gamification: _gamification));
  }

  Future<void> _loadProfile() async {
    final response = await _profileRepo.getProfile();
    response.whenOrNull(
      success: (data) {
        if (data != null) {
          _userData = data;
          UserUtilities().userDataForActiveAccount = data;
        }
      },
    );
  }


  /// Re-reads the active account and re-emits, without a network round trip.
  ///
  /// Profile edits are saved through RegisterCubit, which updates
  /// UserUtilities and returns the fresh user — but leaves this cubit holding
  /// the previous one. ProfileCard only rebuilds on this cubit's state, so
  /// without this the menu page kept showing the old avatar: popping back from
  /// the edit screen doesn't re-run ProfileScreen.initState, so nothing
  /// refetched until a tab switch rebuilt the whole screen.
  void syncFromActiveAccount() {
    _userData = UserUtilities().userDataForActiveAccount;
    emit(ProfileState.idle(userData: _userData, gamification: _gamification));
  }

  Future<void> refreshProfileOnly() async {
    emit(const ProfileState.loading());
    await _loadProfile();
    emit(ProfileState.idle(userData: _userData, gamification: null));
  }


  Future<void> _loadGamification() async {
    final userType = UserUtilities().userDataForActiveAccount?.userType;
    if (userType == UserTypeEnum.parent.name ||
        userType == UserTypeEnum.teacher.name) {
      return;
    }
    final response = await _profileRepo.getGamification();
    response.whenOrNull(success: (data) => _gamification = data);
  }

  // Keep individual methods for specific updates
  Future<void> getProfile() async {
    emit(const ProfileState.loading());
    await _loadProfile();
    emit(ProfileState.idle(userData: _userData, gamification: _gamification));
  }

  Future<void> applyReferralCode(String referralCode) async {
    emit(const ProfileState.applyReferralCodeLoading());
    final response = await _profileRepo.applyReferralCode(referralCode);
    response.when(
      success: (_) {
        emit(const ProfileState.applyReferralCodeSuccess());
        // Refresh to get updated points
         refreshAll(callProfile: true);
      },
      failure: (error) => emit(
        ProfileState.applyReferralCodeError(message: error.errorMessage ?? ""),
      ),
    );
  }
}
