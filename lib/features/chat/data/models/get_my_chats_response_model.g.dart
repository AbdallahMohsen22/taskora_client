// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_my_chats_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetMyChatsResponseModel _$GetMyChatsResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetMyChatsResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ChatSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetMyChatsResponseModelToJson(
        GetMyChatsResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data?.map((e) => e.toJson()).toList(),
    };

ChatSummary _$ChatSummaryFromJson(Map<String, dynamic> json) => ChatSummary(
      id: (json['id'] as num?)?.toInt(),
      otherUser: json['other_user'] == null
          ? null
          : ChatUser.fromJson(json['other_user'] as Map<String, dynamic>),
      product: json['product'] == null
          ? null
          : ChatProduct.fromJson(json['product'] as Map<String, dynamic>),
      lastMessage: json['last_message'] == null
          ? null
          : ChatMessage.fromJson(json['last_message'] as Map<String, dynamic>),
      unreadCount: (json['unread_count'] as num?)?.toInt(),
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$ChatSummaryToJson(ChatSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'other_user': instance.otherUser?.toJson(),
      'product': instance.product?.toJson(),
      'last_message': instance.lastMessage?.toJson(),
      'unread_count': instance.unreadCount,
      'updated_at': instance.updatedAt,
    };
