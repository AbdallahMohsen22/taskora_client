import 'package:json_annotation/json_annotation.dart';

part 'get_notifications_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetNotificationsResponseModel {
  final bool? success;
  final String? message;
  final List<NotificationItem>? data;

  GetNotificationsResponseModel({this.success, this.message, this.data});

  factory GetNotificationsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetNotificationsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetNotificationsResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class NotificationItem {
  final String? id;

  /// Fully-qualified Laravel notification class, e.g.
  /// "App\\Notifications\\OrderCreatedNotification". Use [kind] to read the
  /// short name instead of comparing against this directly.
  final String? type;

  @JsonKey(name: 'notifiable_type')
  final String? notifiableType;

  @JsonKey(name: 'notifiable_id')
  final int? notifiableId;

  final NotificationData? data;

  @JsonKey(name: 'read_at')
  final String? readAt;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  NotificationItem({
    this.id,
    this.type,
    this.notifiableType,
    this.notifiableId,
    this.data,
    this.readAt,
    this.createdAt,
    this.updatedAt,
  });

  bool get isRead => readAt != null;

  /// Short notification class name (e.g. "OrderCreatedNotification"),
  /// used to pick an icon since [data]'s own "type" field isn't present on
  /// every notification kind the backend sends.
  String get kind => type?.split(r'\').last ?? '';

  factory NotificationItem.fromJson(Map<String, dynamic> json) =>
      _$NotificationItemFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationItemToJson(this);
}

@JsonSerializable(explicitToJson: true)
class NotificationData {
  final String? title;
  final String? message;

  /// Only present on some notification kinds (e.g. "order_created",
  /// "gift_sent", "alert") — not a reliable discriminator on its own.
  final String? type;

  @JsonKey(name: 'order_id')
  final int? orderId;

  @JsonKey(name: 'order_number')
  final int? orderNumber;

  @JsonKey(name: 'gift_id')
  final int? giftId;

  @JsonKey(name: 'sender_name')
  final String? senderName;

  final num? amount;

  @JsonKey(name: 'is_sender')
  final bool? isSender;

  @JsonKey(name: 'product_id')
  final int? productId;

  final String? price;
  final String? role;

  NotificationData({
    this.title,
    this.message,
    this.type,
    this.orderId,
    this.orderNumber,
    this.giftId,
    this.senderName,
    this.amount,
    this.isSender,
    this.productId,
    this.price,
    this.role,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) =>
      _$NotificationDataFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationDataToJson(this);
}
