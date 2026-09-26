// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_gifts_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendGiftsRequestModel _$SendGiftsRequestModelFromJson(
  Map<String, dynamic> json,
) => SendGiftsRequestModel(
  firstName: json['first_name'] as String,
  lastName: json['last_name'] as String,
  phone: json['phone'] as String,
  amount: json['amount'] as num,
  cardId: (json['card_id'] as num).toInt(),
  paymentMethod: json['payment_method'] as String,
  message: json['message'] as String?,
);

Map<String, dynamic> _$SendGiftsRequestModelToJson(
  SendGiftsRequestModel instance,
) => <String, dynamic>{
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'phone': instance.phone,
  'amount': instance.amount,
  'card_id': instance.cardId,
  'payment_method': instance.paymentMethod,
  'message': instance.message,
};
