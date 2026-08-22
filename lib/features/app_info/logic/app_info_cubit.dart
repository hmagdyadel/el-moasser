import 'package:el_moasser_app/core/networking/api_error_handler.dart';
import 'package:el_moasser_app/core/networking/api_result.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:pub_semver/pub_semver.dart';

import '../data/app_info_repo.dart';
import 'app_info_states.dart';

class AppInfoCubit extends Cubit<AppInfoStatus> {
  final AppInfoRepo _appInfoRepo;
  bool _isRunning = false;

  AppInfoCubit(this._appInfoRepo) : super(const AppInfoStatus.initial()){
    getAppInfo();
  }
  late PackageInfo packageInfo;

  Future<void> getAppInfo() async {
    if (_isRunning) return; // 🔒 HARD STOP
    _isRunning = true;

    emit(const AppInfoStatus.loading());

    // NOTE: We deliberately do NOT gate on Connectivity().checkConnectivity().
    // It reports the state of network interfaces, not real internet reachability,
    // and returns `none` unreliably (iOS launch/resume races, VPNs, emulators),
    // which caused false "offline" errors even while connected.
    // The actual API call below is the source of truth: if there is truly no
    // connection, the request fails and we surface it via the `failure` branch.

    final packageInfo = await PackageInfo.fromPlatform();
    final appInfo = await _appInfoRepo.getAppInfo(useMock: false);

    appInfo.when(
      success: (response) {
        final data = response!.firstOrNull?.metadata;

        if (data?.appStatus != true) {
          emit(const AppInfoStatus.appStatus());
        }
        else if (data?.userBan == true) {
          emit(const AppInfoStatus.userBan());
        }
        else if (Version.parse(normalizeVersion(data?.appVersion ?? '0.0.0')) >
            Version.parse(normalizeVersion(packageInfo.version))) {
          emit(AppInfoStatus.appVersion(
              data?.majorUpdate == true ? 'major' : 'normal'
          )
          );
        }
        else {
          emit(AppInfoStatus.success(data));
        }

        _isRunning = false;
      },
      failure: (error) {
        // A real connection failure/timeout is the reliable signal that the
        // device is offline (unlike Connectivity().checkConnectivity()).
        final isOffline = error.status == ResponseCode.noInternet ||
            error.status == ResponseCode.timeout;

        emit(AppInfoStatus.error(
          message: isOffline ? "offline" : (error.errorMessage ?? ""),
        ));
        _isRunning = false;
      },
    );

  }
  String normalizeVersion(String version) {
    return version.split('+').first.trim().split("-").first.trim();
  }

}
