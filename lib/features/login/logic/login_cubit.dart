
import 'package:el_moasser_app/core/helpers/device_utilities.dart';
import 'package:el_moasser_app/core/networking/api_error_model.dart';
import 'package:el_moasser_app/features/login/data/models/login_request.dart';
import 'package:el_moasser_app/features/login/data/models/login_response.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/helpers/user_utilities.dart';
import '../../../core/networking/api_error_handler.dart';
import '../../../core/networking/api_result.dart';
import '../data/models/apple_user.dart';
import '../data/models/google_user.dart';
import '../data/models/guest_login_model.dart';
import '../data/repos/login_repo.dart';
import 'login_state.dart';

/// Which control a sign-in attempt belongs to.
///
/// Every route through this cubit reports progress as the same
/// `LoginState.loading()`, so a screen showing more than one of them cannot
/// tell whose request is in flight from the state alone.
enum LoginMethod { credentials, google, apple, guest, refresh }

class LoginCubit extends Cubit<LoginState> {
  final LoginRepository _loginRepo;

  LoginCubit(this._loginRepo) : super(const LoginState.initial()) {
    user.addListener(_checkFields);
    password.addListener(_checkFields);
  }

  final TextEditingController user = TextEditingController();
  final TextEditingController password = TextEditingController();
  final ValueNotifier<bool> fieldsNotEmpty = ValueNotifier<bool>(false);

  /// Which control started the in-flight request, so only that one shows a
  /// loader. Set before the matching `loading` is emitted, so anything
  /// rebuilding on that state already reads the new value.
  ///
  /// Kept beside the state rather than inside it: `LoadingLogin` is matched by
  /// `is` checks across five screens, and giving it a field would mean
  /// regenerating the freezed union for a detail only the login screen and the
  /// add-account sheet care about.
  LoginMethod loadingMethod = LoginMethod.credentials;

  void _checkFields() {
    fieldsNotEmpty.value = user.text.isNotEmpty && password.text.isNotEmpty;
  }

  // ================= EMAIL / PHONE LOGIN =================

  void login({String? optionalUsername}) async {
    try {
      loadingMethod = LoginMethod.credentials;
      emit(const LoginState.loading());

      if (optionalUsername != null) {
        // optionalUsername path
        if (optionalUsername.isEmpty || password.text.isEmpty) {
          debugPrint(password.text);
          debugPrint(optionalUsername.isEmpty.toString());
          emit(const LoginState.emptyInput());
          return;
        }
      } else {
        // normal username path
        if (user.text.isEmpty || password.text.isEmpty) {
          emit(const LoginState.emptyInput());
          return;
        }
      }

      final response = await _loginRepo.login(
        LoginRequest(
          username: optionalUsername ?? user.text,
          password: password.text,
        ),
      );

      response.when(
        success: (data) async {
          user.clear();
          password.clear();

          await UserUtilities().saveLogin(data!);

          emit(LoginState.success(data));
        },
        failure: (error) {
          emit(LoginState.error(error: error));
        },
      );
    } catch (e) {
      emit(LoginState.error(error: ApiErrorModel(errorMessage: e.toString())));
    }
  }

  // ================= GOOGLE LOGIN =================

  Future<void> loginWithGoogle() async {

    try {
      loadingMethod = LoginMethod.google;
      emit(const LoginState.loading());

      final GoogleUser? googleUser = await _loginRepo.loginWithGoogle();

      if (googleUser == null) {
        emit(
          LoginState.error(
            error: ApiErrorModel(errorMessage: "Google sign in was cancelled"),
          ),
        );
        return;
      }

      debugPrint("Google user: ${googleUser.toPrettyJson()}");
      final response = await _loginRepo.verifyLogin(
          googleUser
      );
      response.when(
        success: (data) async {
          user.clear();
          password.clear();

          await UserUtilities().saveLogin(data!);

          emit(LoginState.success(data));
        },
        failure: (error) {
          debugPrint(error.value.toString());
          if(error.code==ResponseCode.notFound){//register new account
            //complete register
            if (error.value != null && error.value is Map) {
              googleUser.userId = error.value['userId'];
            }
            UserUtilities().registrationGoogleUser = googleUser;
            emit(LoginState.error(error: error));
          }
          else{
              emit(LoginState.error(error: error));


          }
        },
      );
    } catch (e) {
      emit(LoginState.error(error: ApiErrorModel(errorMessage: e.toString())));
    }
  }

  // ================= APPLE LOGIN =================

  Future<void> loginWithApple() async {
    try {
      loadingMethod = LoginMethod.apple;
      emit(const LoginState.loading());

      final AppleUser? appleUser = await _loginRepo.loginWithApple();

      if (appleUser == null) {
        emit(
          LoginState.error(
            error: ApiErrorModel(errorMessage: "Apple sign in was cancelled"),
          ),
        );
        return;
      }


      debugPrint("apple user: ${appleUser.toPrettyJson()}");
      final response = await _loginRepo.verifyAppleLogin(
          appleUser
      );
      response.when(
        success: (data) async {
          user.clear();
          password.clear();

          await UserUtilities().saveLogin(data!);

          emit(LoginState.success(data));
        },
        failure: (error) {
          debugPrint(error.value.toString());
          if(error.code==ResponseCode.notFound){//register new account
            //complete register
            if (error.value != null && error.value is Map) {
              appleUser.userId = error.value['userId'];
            }
            UserUtilities().registrationAppleUser = appleUser;
            emit(LoginState.error(error: error));
          }
          else{
            emit(LoginState.error(error: error));


          }
        },
      );
    } catch (e) {
      emit(LoginState.error(error: ApiErrorModel(errorMessage: e.toString())));
    }
  }


  Future<ApiResult<LoginDataModel>>verifyLogin(GoogleUser user)async{
    return _loginRepo.verifyLogin(user);
  }

  // ================= GUEST LOGIN =================

  void loginGuest({
    String? educationType,
    String? eduGradeId,
    String? divisionId,
  }) async {
    try {
      loadingMethod = LoginMethod.guest;
      emit(const LoginState.loading());

      if (educationType == null || eduGradeId == null) {
        emit(const LoginState.emptyInput());
        return;
      }

      final deviceId = await DeviceUtilities().getUniqueDeviceId();

      final response = await _loginRepo.loginGuest(
        GuestLoginModel(
          deviceId: deviceId,
          educationTypeId: educationType,
          gradeId: eduGradeId,
          divisionId: divisionId,
        ),
      );

      response.when(
        success: (data) async {
          user.clear();
          password.clear();

          await UserUtilities().saveLogin(data!,isGuest: true);
          emit(LoginState.success(data));
        },
        failure: (error) {
          emit(LoginState.error(error: error));
        },
      );
    } catch (e) {
      emit(LoginState.error(error: ApiErrorModel(errorMessage: e.toString())));
    }
  }

  // ================= REFRESH TOKEN =================

  Future<void> refreshToken() async {
    try {
      loadingMethod = LoginMethod.refresh;
      emit(const LoginState.loading());

      final response = await _loginRepo.refreshToken();

      response.when(
        success: (data) async {
          await UserUtilities().saveLogin(data!);
          emit(LoginState.success(data));
        },
        failure: (error) {
          emit(LoginState.error(error: error));
        },
      );
    } catch (e) {
      emit(LoginState.error(error: ApiErrorModel(errorMessage: e.toString())));
    }
  }

  // ================= HELPERS =================

  bool isPhoneNumber() {
    final phoneRegex = RegExp(r'^01[0-2]\d{8}$');
    return phoneRegex.hasMatch(user.text);
  }

  void resetErrorState() {
    emit(const LoginState.initial());
  }

  @override
  Future<void> close() {
    user.dispose();
    password.dispose();
    fieldsNotEmpty.dispose();
    return super.close();
  }
}
