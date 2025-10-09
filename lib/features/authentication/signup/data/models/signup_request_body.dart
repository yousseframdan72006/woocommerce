import 'package:json_annotation/json_annotation.dart';

part 'signup_request_body.g.dart';

@JsonSerializable()
class SignupRequestBody {
  String email;
  String password;
  @JsonKey(name: "username")
  String userName;

  SignupRequestBody({
    required this.email,
    required this.userName,
    required this.password,
  });

  Map<String, dynamic> toJson() => _$SignupRequestBodyToJson(this);
}
