import 'package:json_annotation/json_annotation.dart';

part 'api_error_model.g.dart';

@JsonSerializable()
class ApiErrorModel {
  @JsonKey(name: "message")
  final List<String>? messages;
  final String? error;
  final String? error_message;
  final String? statusCode;

  ApiErrorModel({
    this.error_message,
    this.messages,
    this.error,
    this.statusCode,
  });

  factory ApiErrorModel.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorModelFromJson(json);

  String getAllMessage() {
    if (messages == null || messages!.isEmpty) {
      return "Unknow Error occurred";
    } else {
      return messages!.map((msg) => "$msg,").join("\n");
    }
  }
}
