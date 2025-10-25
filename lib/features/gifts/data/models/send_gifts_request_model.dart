import 'package:json_annotation/json_annotation.dart';

part 'send_gifts_request_model.g.dart';

@JsonSerializable()
class SendGiftsRequestModel {
  @JsonKey(name: 'first_name')
  final String firstName;

  @JsonKey(name: 'last_name')
  final String lastName;

  final String phone;
  final String amount;

  @JsonKey(name: 'card_id')
  final int cardId;

  SendGiftsRequestModel({
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.amount,
    required this.cardId,
  });

  Map<String, dynamic> toJson() => _$SendGiftsRequestModelToJson(this);

  factory SendGiftsRequestModel.fromJson(Map<String, dynamic> json) =>
      _$SendGiftsRequestModelFromJson(json);
}
