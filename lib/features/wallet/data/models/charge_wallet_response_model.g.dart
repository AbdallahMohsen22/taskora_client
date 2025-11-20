// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'charge_wallet_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChargeWalletResponseModel _$ChargeWalletResponseModelFromJson(
        Map<String, dynamic> json) =>
    ChargeWalletResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ChargeWalletData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ChargeWalletResponseModelToJson(
        ChargeWalletResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };

ChargeWalletData _$ChargeWalletDataFromJson(Map<String, dynamic> json) =>
    ChargeWalletData(
      paymentUrl: json['payment_url'] as String?,
    );

Map<String, dynamic> _$ChargeWalletDataToJson(ChargeWalletData instance) =>
    <String, dynamic>{
      'payment_url': instance.paymentUrl,
    };
