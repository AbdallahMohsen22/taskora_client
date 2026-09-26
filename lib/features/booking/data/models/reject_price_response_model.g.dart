// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reject_price_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RejectPriceResponseModel _$RejectPriceResponseModelFromJson(
  Map<String, dynamic> json,
) => RejectPriceResponseModel(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data: json['data'],
);

Map<String, dynamic> _$RejectPriceResponseModelToJson(
  RejectPriceResponseModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};
