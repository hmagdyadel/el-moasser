import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/networking/api_result.dart';
import '../data/models/change_password_request.dart';
import '../data/repos/settings_repo.dart';
import 'settings_states.dart';

class SettingsCubit extends Cubit<SettingsStates> {
  final SettingsRepo _settingsRepo;

  SettingsCubit(this._settingsRepo) : super(const SettingsStates.initial());

  Future<void> deleteAccount(String password) async {
    try {
      emit(SettingsStates.loading());

      final response = await _settingsRepo.deleteAccount(password);

      response.when(
        success: (_) => emit(SettingsStates.success(null)),
        failure: (error) =>
            emit(SettingsStates.error(message: error.errorMessage ?? "")),
      );
    } catch (e) {
      emit(SettingsStates.error(message: e.toString()));
    }
  }

  Future<void> changePassword(ChangePasswordRequest request) async {
    try {
      emit(SettingsStates.loading());

      final response = await _settingsRepo.changePassword(request);

      response.when(
        success: (_) => emit(SettingsStates.success(null)),
        failure: (error) =>
            emit(SettingsStates.error(message: error.errorMessage ?? "")),
      );
    } catch (e) {
      emit(SettingsStates.error(message: e.toString()));
    }
  }
}
