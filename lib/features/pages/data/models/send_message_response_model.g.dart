// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_message_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendMessageResponseModel _$SendMessageResponseModelFromJson(
        Map<String, dynamic> json) =>
    SendMessageResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: json['data'],
    );

Map<String, dynamic> _$SendMessageResponseModelToJson(
        SendMessageResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };
