// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_order_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateOrderRequestModel _$CreateOrderRequestModelFromJson(
        Map<String, dynamic> json) =>
    CreateOrderRequestModel(
      itemNumber: json['item_number'] as String,
      serviceId: (json['service_id'] as num).toInt(),
      paymentMethod: json['payment_method'] as String,
      isScheduled: (json['is_scheduled'] as num).toInt(),
      startDate: json['start_date'] as String?,
      startTime: json['start_time'] as String?,
      orderDetails: (json['order_details'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ),
      quantity: (json['quantity'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
      discountValue: (json['discount_value'] as num?)?.toDouble(),
      type: json['type'] as String,
      nearestBranchId: (json['nearest_branch_id'] as num).toInt(),
    );

Map<String, dynamic> _$CreateOrderRequestModelToJson(
    CreateOrderRequestModel instance) {
  final val = <String, dynamic>{
    'item_number': instance.itemNumber,
    'service_id': instance.serviceId,
    'payment_method': instance.paymentMethod,
    'is_scheduled': instance.isScheduled,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('start_date', instance.startDate);
  writeNotNull('start_time', instance.startTime);
  writeNotNull('order_details', instance.orderDetails);
  writeNotNull('quantity', instance.quantity);
  writeNotNull('discount_value', instance.discountValue);
  val['type'] = instance.type;
  val['nearest_branch_id'] = instance.nearestBranchId;
  return val;
}
