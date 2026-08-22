import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../services/navigation_service.dart';
import '../services/network_connection_service.dart';
import 'api_error_handler.dart';
import 'api_error_model.dart';
import 'api_response_model.dart';
import 'api_result.dart';
import 'auth_manger.dart';

abstract class BaseRepository {
  final authManager = GetIt.I<AuthManager>();

  /// This is your universal safe wrapper
  Future<ApiResult<T>> safeApiCall<T>(Future<ApiResponse<T>> Function() apiCall) async {

    if (!await NetworkCheckService.isNetworkConnected()) {
      return ApiResult.failure(DataSource.noInternet.getResponse());
    }
    while (true) {
     try {
        final response = await apiCall();
        if (response.isSuccess)
        {
          return ApiResult.success(
            data: response.value, // may be null → VALID
          );
        }
        else {

          return ApiResult.failure(
            ApiErrorModel(
              errorMessage: response.errorMessage,
              value: response.value,
              status: response.status,
              validations: response.validations,
            ),
          );
        }
      } on DioException catch (error) {

       final apiError = ErrorHandler.handle(error).apiErrorModel;

        final code = apiError.code;
        if (code == ResponseCode.tokenExpired) {
          try {
            await authManager.refreshTokenOnce();
            continue; // retry the same call once
          } catch (_) {
            await NavigationService.handleLogout();
            return ApiResult.failure(DataSource.unauthorized.getResponse());
          }
        }

        if (code == ResponseCode.unauthorized) {
          await NavigationService.handleLogout();
          return ApiResult.failure(DataSource.unauthorized.getResponse());
        }
        if(code==ResponseCode.forbidden&&apiError.status==ResponseCode.userBaned){
          await NavigationService.handleBlockedUser();
          return ApiResult.failure(DataSource.forbidden.getResponse());
        }
       return ApiResult.failure(apiError);
      } catch (e) {
        debugPrint("the error is $e");
        return ApiResult.failure(DataSource.unknown.getResponse());
      }



    }
  }
}


