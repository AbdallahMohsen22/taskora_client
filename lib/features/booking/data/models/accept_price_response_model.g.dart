// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'accept_price_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AcceptPriceResponseModel _$AcceptPriceResponseModelFromJson(
  Map<String, dynamic> json,
) => AcceptPriceResponseModel(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : AcceptPriceData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AcceptPriceResponseModelToJson(
  AcceptPriceResponseModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data?.toJson(),
};

AcceptPriceData _$AcceptPriceDataFromJson(Map<String, dynamic> json) =>
    AcceptPriceData(
      orderId: (json['order_id'] as num?)?.toInt(),
      totalPrice: _numFromJson(json['total_price']),
      paymentMethod: json['payment_method'] as String?,
      isPaid: json['is_paid'] as bool?,
      paymentUrl: json['payment_url'] as String?,
    );

Map<String, dynamic> _$AcceptPriceDataToJson(AcceptPriceData instance) =>
    <String, dynamic>{
      'order_id': instance.orderId,
      'total_price': _numToJson(instance.totalPrice),
      'payment_method': instance.paymentMethod,
      'is_paid': instance.isPaid,
      'payment_url': instance.paymentUrl,
    };
