import 'package:freezed_annotation/freezed_annotation.dart';

part 'signup_response_body.g.dart';

@JsonSerializable()
class SignupResponseBody {
  String email;
  @JsonKey(name: "username")
  String userName;

  SignupResponseBody({required this.email, required this.userName});

  factory SignupResponseBody.formJson(Map<String, dynamic> json) =>
      _$SignupResponseBodyFromJson(json);
}
