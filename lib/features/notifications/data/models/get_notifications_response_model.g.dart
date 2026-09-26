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
  data: json['data'] == null
      ? null
      : NotificationsPage.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetNotificationsResponseModelToJson(
  GetNotificationsResponseModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data?.toJson(),
};

NotificationsPage _$NotificationsPageFromJson(Map<String, dynamic> json) =>
    NotificationsPage(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => NotificationItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      currentPage: (json['current_page'] as num?)?.toInt(),
      lastPage: (json['last_page'] as num?)?.toInt(),
    );

Map<String, dynamic> _$NotificationsPageToJson(NotificationsPage instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'current_page': instance.currentPage,
      'last_page': instance.lastPage,
    };

NotificationItem _$NotificationItemFromJson(Map<String, dynamic> json) =>
    NotificationItem(
      id: json['id'] as String?,
      type: json['type'] as String?,
      notifiableType: json['notifiable_type'] as String?,
      notifiableId: _intFromJson(json['notifiable_id']),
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
      'notifiable_id': _intToJson(instance.notifiableId),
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
      orderId: _intFromJson(json['order_id']),
      orderNumber: _intFromJson(json['order_number']),
      newStatus: json['new_status'] as String?,
      giftId: _intFromJson(json['gift_id']),
      senderName: json['sender_name'] as String?,
      amount: _numFromJson(json['amount']),
      isSender: json['is_sender'] as bool?,
      productId: _intFromJson(json['product_id']),
      price: _stringFromJson(json['price']),
      role: json['role'] as String?,
    );

Map<String, dynamic> _$NotificationDataToJson(NotificationData instance) =>
    <String, dynamic>{
      'title': instance.title,
      'message': instance.message,
      'type': instance.type,
      'order_id': _intToJson(instance.orderId),
      'order_number': _intToJson(instance.orderNumber),
      'new_status': instance.newStatus,
      'gift_id': _intToJson(instance.giftId),
      'sender_name': instance.senderName,
      'amount': _numToJson(instance.amount),
      'is_sender': instance.isSender,
      'product_id': _intToJson(instance.productId),
      'price': _stringToJson(instance.price),
      'role': instance.role,
    };
