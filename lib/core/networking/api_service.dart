import 'package:dio/dio.dart';
import 'package:new_project/core/networking/api_constans.dart';
import 'package:new_project/features/authentication/login/data/models/login_request_body.dart';
import 'package:new_project/features/authentication/login/data/models/login_response_body.dart';
import 'package:new_project/features/authentication/signup/data/models/signup_request_body.dart';
import 'package:new_project/features/authentication/signup/data/models/signup_response_body.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: ApiConstans.apiBaseUrl)
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @POST(ApiConstans.login)
  Future<LoginResponseBody> login(@Body() LoginRequestBody loginRequestBody);

  @POST(ApiConstans.signup)
  Future<SignupResponseBody> signup(
    @Body() SignupRequestBody signupRequestBody,
  );
}
