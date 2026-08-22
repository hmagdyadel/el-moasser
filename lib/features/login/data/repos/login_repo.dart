import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:el_moasser_app/core/helpers/device_utilities.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/features/login/data/models/login_response.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../models/apple_user.dart';
import '../models/google_user.dart';
import '../models/guest_login_model.dart';
import '../models/login_request.dart';

abstract class LoginRepository {
  Future<ApiResult<LoginDataModel>> login(LoginRequest user);

  Future<GoogleUser?> loginWithGoogle();

  Future<AppleUser?> loginWithApple();

  Future<ApiResult<LoginDataModel>> loginGuest(GuestLoginModel guestLoginModel);

  Future<ApiResult<LoginDataModel>> refreshToken();

  Future<ApiResult<LoginDataModel>> verifyLogin(GoogleUser user);

  Future<ApiResult<LoginDataModel>> verifyAppleLogin(AppleUser user);
}

class LoginRepoImpl extends BaseRepository implements LoginRepository {
  static const List<String> _googleScopes = ['email', 'profile'];

  final ApiService _apiService;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  /// [GoogleSignIn.initialize] must be awaited exactly once before any other
  /// call on the singleton, so the future is cached and reused here.
  Future<void>? _googleSignInInitialization;

  LoginRepoImpl(this._apiService);

  Future<void> _ensureGoogleSignInInitialized() {
    return _googleSignInInitialization ??= _googleSignIn.initialize();
  }

  @override
  Future<GoogleUser?> loginWithGoogle() async {
    try {
      await _ensureGoogleSignInInitialized();

      if (!_googleSignIn.supportsAuthenticate()) {
        debugPrint("Google Sign-In: authenticate() unsupported on platform");
        return null;
      }

      final GoogleSignInAccount account = await _googleSignIn.authenticate(
        scopeHint: _googleScopes,
      );

      final GoogleSignInAuthentication auth = account.authentication;
      final GoogleSignInAuthorizationClient authorizationClient =
          account.authorizationClient;

      // Authorization is a separate step from authentication as of v7, and the
      // access token is only available through the authorization client.
      final GoogleSignInClientAuthorization? authorization =
          await authorizationClient.authorizationForScopes(_googleScopes);

      // Server auth codes are only reliably issued on initial login, so a null
      // here is expected on subsequent sign-ins rather than a failure. This
      // must not fail the sign-in, since the account is already authenticated.
      GoogleSignInServerAuthorization? serverAuthorization;
      try {
        serverAuthorization = await authorizationClient.authorizeServer(
          _googleScopes,
        );
      } catch (e) {
        debugPrint("Google Sign-In: server authorization unavailable: $e");
      }

      return GoogleUser(
        id: account.id,
        email: account.email,
        name: account.displayName ?? '',
        photoUrl: account.photoUrl,
        idToken: auth.idToken,
        accessToken: authorization?.accessToken,
        serverAuthCode: serverAuthorization?.serverAuthCode,
        grantedScopes: authorization == null
            ? const <String>[]
            : _googleScopes,
      );
    } on GoogleSignInException catch (e) {
      // A cancelled flow is a normal outcome, not an error worth logging.
      if (e.code != GoogleSignInExceptionCode.canceled) {
        debugPrint("Google Sign-In Error: ${e.code} ${e.description}");
      }
      return null;
    } catch (e, stackTrace) {
      debugPrint("Google Sign-In Error: $e");
      debugPrintStack(stackTrace: stackTrace);
      return null;
    }
  }

  @override
  Future<AppleUser?> loginWithApple() async {
    try {
      // Sign in with Apple is only offered on Apple platforms; on anything
      // else (and on older iOS versions) the native flow isn't available.
      if (!await SignInWithApple.isAvailable()) {
        debugPrint("Apple Sign-In: unavailable on this platform");
        return null;
      }

      // Apple embeds the SHA-256 of the nonce in the identity token, so the
      // raw value is kept and handed to the backend to verify the token
      // belongs to this request.
      final String rawNonce = _generateNonce();
      final String hashedNonce = sha256.convert(utf8.encode(rawNonce)).toString();

      final AuthorizationCredentialAppleID credential =
          await SignInWithApple.getAppleIDCredential(
        scopes: const [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        nonce: hashedNonce,
      );

      // Apple only returns the user identifier on the very first sign-in;
      // afterwards it comes back null, so fall back to the identity token's
      // subject claim which is the same stable id.
      final String? userIdentifier = credential.userIdentifier ?? _subjectFromIdentityToken(credential.identityToken);

      if (userIdentifier == null || userIdentifier.isEmpty) {
        debugPrint("Apple Sign-In Error: no user identifier in credential");
        return null;
      }
      // Name is likewise first-sign-in only, so it may legitimately be empty.
      final String fullName = [
        credential.givenName ?? '',
        credential.familyName ?? '',
      ].where((part) => part.isNotEmpty).join(' ');

      return AppleUser(
        id: userIdentifier,
        name: fullName,
        email: credential.email,
        givenName: credential.givenName,
        familyName: credential.familyName,
        identityToken: credential.identityToken,
        authorizationCode: credential.authorizationCode,
        nonce: rawNonce,
      );
    } on SignInWithAppleAuthorizationException catch (e) {
      // A cancelled flow is a normal outcome, not an error worth logging.
      if (e.code != AuthorizationErrorCode.canceled) {
        debugPrint("Apple Sign-In Error: ${e.code} ${e.message}");
      }
      return null;
    } catch (e, stackTrace) {
      debugPrint("Apple Sign-In Error: $e");
      debugPrintStack(stackTrace: stackTrace);
      return null;
    }
  }

  /// Cryptographically random string used as the Apple request nonce.
  String _generateNonce([int length = 32]) {
    const String charset =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz-._';
    final Random random = Random.secure();
    return List.generate(
      length,
      (_) => charset[random.nextInt(charset.length)],
    ).join();
  }

  /// Reads the `sub` claim (Apple's stable user id) out of the identity token
  /// without verifying it — verification is the backend's job; this is only
  /// used to recover the id on repeat sign-ins.
  String? _subjectFromIdentityToken(String? identityToken) {
    if (identityToken == null) return null;
    try {
      final List<String> parts = identityToken.split('.');
      if (parts.length != 3) return null;

      final String payload = utf8.decode(
        base64Url.decode(base64Url.normalize(parts[1])),
      );
      final decoded = jsonDecode(payload);
      if (decoded is! Map<String, dynamic>) return null;

      return decoded['sub'] as String?;
    } catch (e) {
      debugPrint("Apple Sign-In: could not read token subject: $e");
      return null;
    }
  }

  @override
  Future<ApiResult<LoginDataModel>> login(LoginRequest user) async {
    return safeApiCall(() => _apiService.login(user, "AppUtilities().fcmToken"));

  }

  @override
  Future<ApiResult<LoginDataModel>> loginGuest(GuestLoginModel guestLoginModel,) async {
    try {
      return await safeApiCall(
        () =>
            _apiService.loginGuest(guestLoginModel, "AppUtilities().fcmToken"),
      );
    } catch (e) {
      if (e is DioException) {
        final errorHandler = ErrorHandler.handle(e);
        return ApiResult.failure(errorHandler.apiErrorModel);
      }
      return ApiResult.failure(DataSource.unknown.getResponse());
    }
  }

  @override
  Future<ApiResult<LoginDataModel>> refreshToken() async {
    try {
      return await safeApiCall(() => _apiService.refreshToken({"refreshToken": UserUtilities().refreshToken!}));
    } catch (e) {
      if (e is DioException) {
        final errorHandler = ErrorHandler.handle(e);
        return ApiResult.failure(errorHandler.apiErrorModel);
      }
      return ApiResult.failure(DataSource.unknown.getResponse());
    }
  }
  @override
  Future<ApiResult<LoginDataModel>> verifyLogin(GoogleUser user) async {
    try {
      final deviceID=await DeviceUtilities().getUniqueDeviceId();
      return await safeApiCall(() => _apiService.verifyLogin(user.toBackendJson(deviceId: deviceID)));
    } catch (e) {
      return ApiResult.failure(DataSource.unknown.getResponse());
    }
  }

  @override
  Future<ApiResult<LoginDataModel>> verifyAppleLogin(AppleUser user) async {
    try {
      final deviceID=await DeviceUtilities().getUniqueDeviceId();
      return await safeApiCall(() => _apiService.verifyLogin(user.toBackendJson(deviceId: deviceID)));
    } catch (e) {
      return ApiResult.failure(DataSource.unknown.getResponse());
    }
  }
}
