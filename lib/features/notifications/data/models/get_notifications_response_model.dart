import 'package:json_annotation/json_annotation.dart';

part 'get_notifications_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetNotificationsResponseModel {
  final bool? success;
  final String? message;

  // The endpoint returns a Laravel paginator object here, not a bare array
  // (data.data holds the actual list) — parsing this as List<NotificationItem>
  // directly throws, since json_serializable sees a Map where it expects a List.
  final NotificationsPage? data;

  GetNotificationsResponseModel({this.success, this.message, this.data});

  factory GetNotificationsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetNotificationsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetNotificationsResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class NotificationsPage {
  final List<NotificationItem>? data;

  @JsonKey(name: 'current_page')
  final int? currentPage;

  @JsonKey(name: 'last_page')
  final int? lastPage;

  NotificationsPage({this.data, this.currentPage, this.lastPage});

  factory NotificationsPage.fromJson(Map<String, dynamic> json) =>
      _$NotificationsPageFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationsPageToJson(this);
}

// This backend has repeatedly changed a field's JSON type between requests
// (order_id has arrived as both 63 and "63"; price has arrived as both
// "500" and 300) — json_serializable's generated `as int?`/`as String?`
// casts throw the moment the type doesn't match what was seen when the code
// was generated. Every loosely-typed numeric/string field below goes
// through one of these lenient converters instead of a direct cast, so a
// future type flip on any of them degrades to a null/best-effort value
// rather than crashing the whole notifications list.
int? _intFromJson(Object? value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is num) return value.toInt();
  return int.tryParse(value.toString());
}

Object? _intToJson(int? value) => value;

num? _numFromJson(Object? value) {
  if (value == null) return null;
  if (value is num) return value;
  return num.tryParse(value.toString());
}

Object? _numToJson(num? value) => value;

String? _stringFromJson(Object? value) => value?.toString();

Object? _stringToJson(String? value) => value;

@JsonSerializable(explicitToJson: true)
class NotificationItem {
  final String? id;

  /// Fully-qualified Laravel notification class, e.g.
  /// "App\\Notifications\\OrderCreatedNotification". Use [kind] to read the
  /// short name instead of comparing against this directly.
  final String? type;

  @JsonKey(name: 'notifiable_type')
  final String? notifiableType;

  @JsonKey(
    name: 'notifiable_id',
    fromJson: _intFromJson,
    toJson: _intToJson,
  )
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

  // Used for the optimistic local update after a "mark all read" call,
  // so the list reflects it immediately instead of waiting on a refetch.
  NotificationItem markAsRead() => NotificationItem(
    id: id,
    type: type,
    notifiableType: notifiableType,
    notifiableId: notifiableId,
    data: data,
    readAt: readAt ?? DateTime.now().toUtc().toIso8601String(),
    createdAt: createdAt,
    updatedAt: updatedAt,
  );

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

  @JsonKey(name: 'order_id', fromJson: _intFromJson, toJson: _intToJson)
  final int? orderId;

  @JsonKey(
    name: 'order_number',
    fromJson: _intFromJson,
    toJson: _intToJson,
  )
  final int? orderNumber;

  @JsonKey(name: 'new_status')
  final String? newStatus;

  @JsonKey(name: 'gift_id', fromJson: _intFromJson, toJson: _intToJson)
  final int? giftId;

  @JsonKey(name: 'sender_name')
  final String? senderName;

  @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
  final num? amount;

  @JsonKey(name: 'is_sender')
  final bool? isSender;

  @JsonKey(
    name: 'product_id',
    fromJson: _intFromJson,
    toJson: _intToJson,
  )
  final int? productId;

  // "500" in one response, 300 (an int) in another — this is the field
  // that originally crashed parsing.
  @JsonKey(fromJson: _stringFromJson, toJson: _stringToJson)
  final String? price;

  final String? role;

  NotificationData({
    this.title,
    this.message,
    this.type,
    this.orderId,
    this.orderNumber,
    this.newStatus,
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
