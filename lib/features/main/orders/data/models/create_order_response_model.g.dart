// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_order_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateOrderResponseModel _$CreateOrderResponseModelFromJson(
        Map<String, dynamic> json) =>
    CreateOrderResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : CreateOrderData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CreateOrderResponseModelToJson(
        CreateOrderResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

CreateOrderData _$CreateOrderDataFromJson(Map<String, dynamic> json) =>
    CreateOrderData(
      paymentUrl: json['payment_url'] as String?,
      orderId: (json['order_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CreateOrderDataToJson(CreateOrderData instance) =>
    <String, dynamic>{
      'payment_url': instance.paymentUrl,
      'order_id': instance.orderId,
    };
