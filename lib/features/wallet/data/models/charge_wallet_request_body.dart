import 'package:json_annotation/json_annotation.dart';

part 'charge_wallet_request_body.g.dart';

@JsonSerializable()
class ChargeWalletRequestBody {
  final int amount;

  ChargeWalletRequestBody({
    required this.amount,
  });

  factory ChargeWalletRequestBody.fromJson(Map<String, dynamic> json) =>
      _$ChargeWalletRequestBodyFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ChargeWalletRequestBodyToJson(this);
}
