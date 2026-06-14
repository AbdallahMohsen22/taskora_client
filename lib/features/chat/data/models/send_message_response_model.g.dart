// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_message_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendChatMessageResponseModel _$SendChatMessageResponseModelFromJson(
        Map<String, dynamic> json) =>
    SendChatMessageResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ChatMessage.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SendChatMessageResponseModelToJson(
        SendChatMessageResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };
