// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'accept_price_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AcceptPriceResponseModel _$AcceptPriceResponseModelFromJson(
        Map<String, dynamic> json) =>
    AcceptPriceResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : AcceptPriceData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AcceptPriceResponseModelToJson(
        AcceptPriceResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

AcceptPriceData _$AcceptPriceDataFromJson(Map<String, dynamic> json) =>
    AcceptPriceData(
      paymentUrl: json['payment_url'] as String?,
      orderId: (json['order_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AcceptPriceDataToJson(AcceptPriceData instance) =>
    <String, dynamic>{
      'payment_url': instance.paymentUrl,
      'order_id': instance.orderId,
    };
