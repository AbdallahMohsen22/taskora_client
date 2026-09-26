import 'package:json_annotation/json_annotation.dart';

part 'send_gifts_request_model.g.dart';

@JsonSerializable()
class SendGiftsRequestModel {

  SendGiftsRequestModel({
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.amount,
    required this.cardId,
    required this.paymentMethod,
    this.message,
  });

  factory SendGiftsRequestModel.fromJson(Map<String, dynamic> json) =>
      _$SendGiftsRequestModelFromJson(json);
  @JsonKey(name: 'first_name')
  final String firstName;

  @JsonKey(name: 'last_name')
  final String lastName;

  final String phone;
  final num amount;

  @JsonKey(name: 'card_id')
  final int cardId;

  // 'wallet' (pay from wallet balance) or 'credit' (returns a payment_url).
  @JsonKey(name: 'payment_method')
  final String paymentMethod;

  final String? message;

  Map<String, dynamic> toJson() => _$SendGiftsRequestModelToJson(this);
}
