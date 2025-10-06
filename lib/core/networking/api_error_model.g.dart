// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_error_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiErrorModel _$ApiErrorModelFromJson(Map<String, dynamic> json) =>
    ApiErrorModel(
      error_message: json['error_message'] as String?,
      messages:
          (json['message'] as List<dynamic>?)?.map((e) => e as String).toList(),
      error: json['error'] as String?,
      statusCode: json['statusCode'] as String?,
    );

Map<String, dynamic> _$ApiErrorModelToJson(ApiErrorModel instance) =>
    <String, dynamic>{
      'message': instance.messages,
      'error': instance.error,
      'error_message': instance.error_message,
      'statusCode': instance.statusCode,
    };
