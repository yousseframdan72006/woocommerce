import 'package:dio/dio.dart';
import 'package:new_project/core/networking/api_error_model.dart';

class ApiErrorHandler {
  static ApiErrorModel handle(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.badCertificate:
          return ApiErrorModel(
            error_message:
                "Failed to verify the SSL certificate. Please try again later or use a different network.",
          );
        case DioExceptionType.connectionError:
          return ApiErrorModel(
            error_message:
                "A connection error occurred. Please check your internet connection",
          );
        case DioExceptionType.connectionTimeout:
          return ApiErrorModel(
            error_message:
                "Connection to the server timed out. Please try again later",
          );
        case DioExceptionType.receiveTimeout:
          return ApiErrorModel(
            error_message:
                "The server took too long to respond. Please check your connection",
          );
        case DioExceptionType.sendTimeout:
          return ApiErrorModel(
            error_message:
                "Sending the request took too long. Please try again",
          );
        case DioExceptionType.unknown:
          return ApiErrorModel(
            error_message:
                "An unknown error occurred. Check your internet or restart the app",
          );
        case DioExceptionType.cancel:
          return ApiErrorModel(
            error_message: "The request was canceled before completion",
          );
        case DioExceptionType.badResponse:
          return _handleError(error.response?.data);

        default:
          return ApiErrorModel(
            error_message: "Something went wrong. Please try again later",
          );
      }
    } else {
      return ApiErrorModel(error_message: "unknown error occurred");
    }
  }

  static ApiErrorModel _handleError(dynamic data) {
    return ApiErrorModel(
      messages: data["message"],
      statusCode: data["statusCode"],
      error: data["error"],
    );
  }
}
