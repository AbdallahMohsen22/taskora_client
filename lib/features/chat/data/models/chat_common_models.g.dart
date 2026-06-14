// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_common_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatUser _$ChatUserFromJson(Map<String, dynamic> json) => ChatUser(
      id: (json['id'] as num?)?.toInt(),
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      avatar: json['avatar'] as String?,
    );

Map<String, dynamic> _$ChatUserToJson(ChatUser instance) => <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'avatar': instance.avatar,
    };

ChatProduct _$ChatProductFromJson(Map<String, dynamic> json) => ChatProduct(
      id: (json['id'] as num?)?.toInt(),
      title: json['title'] as String?,
    );

Map<String, dynamic> _$ChatProductToJson(ChatProduct instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
    };

ChatMessage _$ChatMessageFromJson(Map<String, dynamic> json) => ChatMessage(
      id: (json['id'] as num?)?.toInt(),
      chatId: (json['chat_id'] as num?)?.toInt(),
      senderId: (json['sender_id'] as num?)?.toInt(),
      message: json['message'] as String?,
      isRead: json['is_read'],
      readAt: json['read_at'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      sender: json['sender'] == null
          ? null
          : ChatUser.fromJson(json['sender'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ChatMessageToJson(ChatMessage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'chat_id': instance.chatId,
      'sender_id': instance.senderId,
      'message': instance.message,
      'is_read': instance.isRead,
      'read_at': instance.readAt,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'sender': instance.sender?.toJson(),
    };
