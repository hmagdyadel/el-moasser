import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';

import 'api_error_model.dart';

/// Universal API Error Handler
class ErrorHandler implements Exception {
  final ApiErrorModel apiErrorModel;

  ErrorHandler.handle(DioException error)
      : apiErrorModel = _handleDioError(error);
}

/// Handles DioException and maps to ApiErrorModel
ApiErrorModel _handleDioError(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return DataSource.timeout.getResponse(error: error);

    case DioExceptionType.cancel:
      return DataSource.cancel.getResponse(error: error);

    case DioExceptionType.connectionError:
    case DioExceptionType.badCertificate:
      // A server that rejects an oversized body usually closes the connection
      // mid-upload, which surfaces here as a connection error. Blaming the
      // network for that is misleading — the device is online, the attachment
      // is the problem — so uploads get their own message.
      if (_isUpload(error)) {
        return DataSource.uploadFailed.getResponse(error: error);
      }
      return DataSource.noInternet.getResponse(error: error);

    case DioExceptionType.badResponse:
      final httpStatus = error.response?.statusCode;

      switch (httpStatus) {
        case ResponseCode.unauthorized:
          return DataSource.unauthorized.getResponse(error: error);
        case ResponseCode.notFound:
          return DataSource.notFound.getResponse(error: error);
        case ResponseCode.internalServerError:
          return DataSource.serverError.getResponse(error: error);
        case ResponseCode.tokenExpired:
          return DataSource.tokenExpired.getResponse(error: error);
        case ResponseCode.badRequest:
          return DataSource.badRequest.getResponse(error: error);
        case ResponseCode.forbidden:
          return DataSource.forbidden.getResponse(error: error);
        case ResponseCode.payloadTooLarge:
          return DataSource.payloadTooLarge.getResponse(error: error);
        default:
          return DataSource.unknown.getResponse(error: error);
      }

    default:
      return DataSource.unknown.getResponse(error: error);
  }
}

/// Whether the failed request was carrying a file upload (multipart body).
/// Used to tell "the network dropped" apart from "the server refused the body".
bool _isUpload(DioException error) => error.requestOptions.data is FormData;

/// Server / HTTP codes
class ResponseCode {
  const ResponseCode._();

  static const int success = 200;
  static const int unauthorized = 401;
  static const int forbidden = 403;
  static const int userBaned = 1003;
  static const int notFound = 404;
  static const int badRequest = 400;
  static const int payloadTooLarge = 413;
  static const int tokenExpired = 423;
  static const int internalServerError = 500;

  // Local / custom codes
  static const int noInternet = -1;
  static const int timeout = -2;
  static const int cancel = -3;
  static const int unknown = -4;
}

/// API Data Sources
enum DataSource {
  success,
  unauthorized,
  forbidden,
  notFound,
  badRequest,
  payloadTooLarge,
  uploadFailed,
  tokenExpired,
  serverError,
  noInternet,
  timeout,
  cancel,
  unknown,
}

/// Extension to map DataSource → ApiErrorModel
extension DataSourceExtension on DataSource {
  ApiErrorModel getResponse({dynamic error}) {
    return ApiErrorModel(
      status: _extractBackendErrorStatus(error) ??
          _defaultStatus(this), // server or HTTP code
      errorMessage: _extractBackendErrorMessage(error) ??
          _defaultMessage(this),
      code: error?.response?.statusCode,
      validations: _extractValidations(error),
      value: _extractBackendValue(error), // ← extract "value" from server JSON
    );
  }

  int _defaultStatus(DataSource source) {
    switch (source) {
      case DataSource.unauthorized:
        return ResponseCode.unauthorized;
      case DataSource.notFound:
        return ResponseCode.notFound;
      case DataSource.badRequest:
        return ResponseCode.badRequest;
      case DataSource.payloadTooLarge:
        return ResponseCode.payloadTooLarge;
      case DataSource.tokenExpired:
        return ResponseCode.tokenExpired;
      case DataSource.serverError:
        return ResponseCode.internalServerError;
      case DataSource.noInternet:
        return ResponseCode.noInternet;
      case DataSource.timeout:
        return ResponseCode.timeout;
      case DataSource.cancel:
        return ResponseCode.cancel;
      case DataSource.forbidden:
        return ResponseCode.forbidden;
      default:
        return ResponseCode.unknown;
    }
  }

  String _defaultMessage(DataSource source) {
    switch (source) {
      case DataSource.unauthorized:
        return "Unauthorized access";
      case DataSource.notFound:
        return "Resource not found";
      case DataSource.badRequest:
        return "Bad request";
      // Localized: these two are the ones a teacher actually hits when an
      // attachment is too big, and they must read as a size problem — not as a
      // network or unknown failure.
      case DataSource.payloadTooLarge:
        return "attachment_too_large".tr();
      case DataSource.uploadFailed:
        return "attachment_upload_failed".tr();
      case DataSource.tokenExpired:
        return "Token expired";
      case DataSource.serverError:
        return "Server error, please try again";
      case DataSource.noInternet:
        return "No internet connection";
      case DataSource.timeout:
        return "Request timeout";
      case DataSource.cancel:
        return "Request cancelled";
      case DataSource.forbidden:
        return "The user is banned";
      default:
        return "Unknown error";
    }
  }
}

/// Extract HTTP/Server status code from response JSON
int? _extractBackendErrorStatus(dynamic error) {
  try {
    final data = error?.response?.data;
    if (data is Map<String, dynamic>) {
      return data['status'] is int
          ? data['status']
          : int.tryParse(data['status']?.toString() ?? '');
    }
  } catch (_) {}
  return null;
}



/// Extract server error message
String? _extractBackendErrorMessage(dynamic error) {
  try {
    final data = error?.response?.data;
    if (data is Map<String, dynamic>) {
      return data['errorMessage']?.toString() ?? data['message']?.toString();
    }
  } catch (_) {}
  return null;
}

/// Extract the "value" field from server response (e.g. {userId: "..."} on 404)
dynamic _extractBackendValue(dynamic error) {
  try {
    final data = error?.response?.data;
    if (data is Map<String, dynamic>) {
      return data['value'];
    }
  } catch (_) {}
  return null;
}

/// Extract validations if server sends them
Map<String, List<String>>? _extractValidations(dynamic error) {
  try {
    final data = error?.response?.data;
    if (data is Map<String, dynamic>) {
      final rawValidations = data['validations'];
      if (rawValidations is Map<String, dynamic>) {
        return rawValidations.map(
              (key, value) => MapEntry(key, List<String>.from(value)),
        );
      }
    }
  } catch (_) {}
  return null;
}
