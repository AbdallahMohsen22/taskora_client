// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'start_chat_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StartChatRequestBody _$StartChatRequestBodyFromJson(
        Map<String, dynamic> json) =>
    StartChatRequestBody(
      receiverId: (json['receiver_id'] as num).toInt(),
      productId: (json['product_id'] as num).toInt(),
    );

Map<String, dynamic> _$StartChatRequestBodyToJson(
        StartChatRequestBody instance) =>
    <String, dynamic>{
      'receiver_id': instance.receiverId,
      'product_id': instance.productId,
    };
