import 'package:new_project/core/networking/api_error_handler.dart';
import 'package:new_project/core/networking/api_result.dart';
import 'package:new_project/core/networking/api_service.dart';
import 'package:new_project/features/authentication/signup/data/models/signup_request_body.dart';
import 'package:new_project/features/authentication/signup/data/models/signup_response_body.dart';

class SignupRepo {
  final ApiService _apiService;
  SignupRepo(this._apiService);

  Future<ApiResult<SignupResponseBody>> signup(
    SignupRequestBody signupRequestBody,
  ) async {
    try {
      final response = await _apiService.signup(signupRequestBody);
      return ApiResult.success(response);
    } catch (error) {
      final apiError = ApiErrorHandler.handle(error);
      return ApiResult.failure(apiError);
    }
  }
}
