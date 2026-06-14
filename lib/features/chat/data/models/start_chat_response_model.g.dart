// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'start_chat_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StartChatResponseModel _$StartChatResponseModelFromJson(
        Map<String, dynamic> json) =>
    StartChatResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ChatRoomModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$StartChatResponseModelToJson(
        StartChatResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };

ChatRoomModel _$ChatRoomModelFromJson(Map<String, dynamic> json) =>
    ChatRoomModel(
      id: (json['id'] as num?)?.toInt(),
      userOneId: json['user_one_id'],
      userTwoId: json['user_two_id'],
      productId: json['product_id'],
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      userOne: json['user_one'] == null
          ? null
          : ChatUser.fromJson(json['user_one'] as Map<String, dynamic>),
      userTwo: json['user_two'] == null
          ? null
          : ChatUser.fromJson(json['user_two'] as Map<String, dynamic>),
      product: json['product'] == null
          ? null
          : ChatProduct.fromJson(json['product'] as Map<String, dynamic>),
      lastMessage: json['last_message'] == null
          ? null
          : ChatMessage.fromJson(json['last_message'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ChatRoomModelToJson(ChatRoomModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_one_id': instance.userOneId,
      'user_two_id': instance.userTwoId,
      'product_id': instance.productId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'user_one': instance.userOne?.toJson(),
      'user_two': instance.userTwo?.toJson(),
      'product': instance.product?.toJson(),
      'last_message': instance.lastMessage?.toJson(),
    };
