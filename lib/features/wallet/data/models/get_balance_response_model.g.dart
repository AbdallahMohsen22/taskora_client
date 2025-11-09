// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_balance_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetBalanceResponseModel _$GetBalanceResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetBalanceResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: json['data'] == null
          ? null
          : BalanceData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetBalanceResponseModelToJson(
        GetBalanceResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

BalanceData _$BalanceDataFromJson(Map<String, dynamic> json) => BalanceData(
      balance: json['balance'] as String,
      reservedBalance: json['reserved_balance'] as String,
    );

Map<String, dynamic> _$BalanceDataToJson(BalanceData instance) =>
    <String, dynamic>{
      'balance': instance.balance,
      'reserved_balance': instance.reservedBalance,
    };
