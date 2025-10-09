import 'package:dio/dio.dart';
import 'package:new_project/core/networking/api_error_model.dart';

class ApiErrorHandler {
  static ApiErrorModel handle(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.badCertificate:
          return ApiErrorModel(
            message:
                "Failed to verify the SSL certificate. Please try again later or use a different network.",
          );
        case DioExceptionType.connectionError:
          return ApiErrorModel(
            message:
                "A connection error occurred. Please check your internet connection",
          );
        case DioExceptionType.connectionTimeout:
          return ApiErrorModel(
            message:
                "Connection to the server timed out. Please try again later",
          );
        case DioExceptionType.receiveTimeout:
          return ApiErrorModel(
            message:
                "The server took too long to respond. Please check your connection",
          );
        case DioExceptionType.sendTimeout:
          return ApiErrorModel(
            message: "Sending the request took too long. Please try again",
          );
        case DioExceptionType.unknown:
          return ApiErrorModel(
            message:
                "An unknown error occurred. Check your internet or restart the app",
          );
        case DioExceptionType.cancel:
          return ApiErrorModel(
            message: "The request was canceled before completion",
          );
        case DioExceptionType.badResponse:
          return _handleError(error.response?.data);

        default:
          return ApiErrorModel(
            message: "Something went wrong. Please try again later",
          );
      }
    } else {
      return ApiErrorModel(message: "unknown error occurred");
    }
  }

  static ApiErrorModel _handleError(dynamic data) {
    return ApiErrorModel(message: data["message"]);
  }
}
