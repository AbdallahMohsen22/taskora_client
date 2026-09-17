// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_notifications_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetNotificationsResponseModel _$GetNotificationsResponseModelFromJson(
  Map<String, dynamic> json,
) => GetNotificationsResponseModel(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => NotificationItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$GetNotificationsResponseModelToJson(
  GetNotificationsResponseModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data?.map((e) => e.toJson()).toList(),
};

NotificationItem _$NotificationItemFromJson(Map<String, dynamic> json) =>
    NotificationItem(
      id: json['id'] as String?,
      type: json['type'] as String?,
      notifiableType: json['notifiable_type'] as String?,
      notifiableId: (json['notifiable_id'] as num?)?.toInt(),
      data: json['data'] == null
          ? null
          : NotificationData.fromJson(json['data'] as Map<String, dynamic>),
      readAt: json['read_at'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$NotificationItemToJson(NotificationItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'notifiable_type': instance.notifiableType,
      'notifiable_id': instance.notifiableId,
      'data': instance.data?.toJson(),
      'read_at': instance.readAt,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

NotificationData _$NotificationDataFromJson(Map<String, dynamic> json) =>
    NotificationData(
      title: json['title'] as String?,
      message: json['message'] as String?,
      type: json['type'] as String?,
      orderId: (json['order_id'] as num?)?.toInt(),
      orderNumber: (json['order_number'] as num?)?.toInt(),
      giftId: (json['gift_id'] as num?)?.toInt(),
      senderName: json['sender_name'] as String?,
      amount: json['amount'] as num?,
      isSender: json['is_sender'] as bool?,
      productId: (json['product_id'] as num?)?.toInt(),
      price: json['price'] as String?,
      role: json['role'] as String?,
    );

Map<String, dynamic> _$NotificationDataToJson(NotificationData instance) =>
    <String, dynamic>{
      'title': instance.title,
      'message': instance.message,
      'type': instance.type,
      'order_id': instance.orderId,
      'order_number': instance.orderNumber,
      'gift_id': instance.giftId,
      'sender_name': instance.senderName,
      'amount': instance.amount,
      'is_sender': instance.isSender,
      'product_id': instance.productId,
      'price': instance.price,
      'role': instance.role,
    };
