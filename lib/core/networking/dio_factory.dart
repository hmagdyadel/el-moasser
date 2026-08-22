import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../flavors/flavor_config.dart';
import '../constants/string_constants.dart';
import '../helpers/device_utilities.dart';
import '../helpers/user_utilities.dart';
import '../services/navigation_service.dart';

class DioFactory {
  DioFactory._();

  static Dio? dio;

  static String? _cachedDeviceId;

  /// Loads (and caches) the device identifier without blocking the caller.
  ///
  /// Dio is created with a temporary placeholder and the real value is swapped
  /// in as soon as it's available. This keeps the very first native platform
  /// call (android_id / identifierForVendor) off the critical startup path,
  /// which in debug mode could otherwise stall while the VM service attaches
  /// and leave the app stuck on the native launch logo.
  static Future<String> getDeviceId() async {
    if (_cachedDeviceId != null) return _cachedDeviceId!;
    try {
      _cachedDeviceId = await DeviceUtilities().getUniqueDeviceId();
    } catch (_) {
      _cachedDeviceId = 'emptyDeviceId';
    }
    return _cachedDeviceId!;
  }

  static Future<Dio> getDio() async {
    // await AppUtilities.instance
    //     .importantInitialize(); // Ensure data is loaded before creating Dio

    Duration timeOut = const Duration(seconds: 30);
    if (dio == null) {
      dio = Dio(BaseOptions(baseUrl: FlavorConfig.instance.baseUrl));
      dio!
        ..options.connectTimeout = timeOut
        ..options.receiveTimeout = timeOut
        ..options.headers = {
          //  "x-api-key": ApiConstants.xApiKey,
          "device-id": _cachedDeviceId ?? 'emptyDeviceId',
        };

      addDioInterceptor();

      // Swap in the real device id once it's ready, without ever blocking
      // first-frame initialization.
      unawaited(
        getDeviceId().then((id) {
          dio?.options.headers['device-id'] = id;
        }),
      );

      return dio!;
    } else {
      return dio!;
    }
  }

  static void addDioInterceptor() {
    dio?.interceptors.addAll([
      PrettyDioLogger(
        requestBody: true,
        requestHeader: true,
        responseHeader: false,
        responseBody: true,
        request: true,
      ),
      ErrorInterceptor(),
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) async {
          // get current locale from EasyLocalization using navigator context
          final context = NavigationService.navigatorKey.currentContext;
          if (context != null) {
            options.headers['Accept-Language'] = context.locale.languageCode;
          } else {
            // fallback to saved language in your utilities
            options.headers['Accept-Language'] = defaultAppLanguageCode;
          }
          final token = UserUtilities().serverToken ?? "empty Token";
          options.headers['Authorization'] = token;
          if(FlavorConfig.isDev()) {
            options.headers['X-Debug-Error'] = true;
          }
          //debugPrint("Authorization: $token");
          //    print("user type ${UserUtilities().loginData?.userData.userType}");
          // print("act as child ${UserUtilities().loginData?.actAsChild}");
          //  print("activeChildForParent ${UserUtilities().activeChildForParent?.id?.toString()}");

          final skipChildId = options.headers.remove('skip-child-id') == true;
          final childId = UserUtilities().activeChildForParent?.id;

          if (childId != null && !skipChildId) {
            debugPrint("""
✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅
✅Sending request  ${options.uri} for child $childId with name ${UserUtilities().activeChildForParent?.fullName}      ✅
✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅
                                        """);
            options.headers['X-Child-Id'] = childId;
          }

          return handler.next(options);
        },
        onError: (DioException err, ErrorInterceptorHandler handler) {
          handler.next(err);
        },
        onResponse: (Response response, ResponseInterceptorHandler handler) {
          handler.next(response);
        },
      ),
    ]);
  }
}

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Check for network connectivity issues
    if (err.type == DioExceptionType.connectionError ||
        err.type == DioExceptionType.connectionTimeout) {
      final connectivityResult = await Connectivity().checkConnectivity();
      if (connectivityResult.last == ConnectivityResult.none) {
        // Create a custom error for no internet
        final noInternetError = DioException(
          requestOptions: err.requestOptions,
          type: DioExceptionType.connectionError,
          error: 'No internet connection',
        );
        return handler.next(noInternetError);
      }
    }

    // Handle unauthorized errors (401)
    // if (err.response?.statusCode == 401) {
    //   // You could trigger a logout or token refresh here
    //   // For example: AuthService.instance.logout();
    // }

    // Pass the error to the next handler
    return handler.next(err);
  }
}
