import 'package:json_annotation/json_annotation.dart';

part 'charge_wallet_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ChargeWalletResponseModel {
  final bool? success;
  final String? message;
  final ChargeWalletData? data;

  ChargeWalletResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory ChargeWalletResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ChargeWalletResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ChargeWalletResponseModelToJson(this);
}

@JsonSerializable()
class ChargeWalletData {
  @JsonKey(name: "payment_url")
  final String? paymentUrl;

  ChargeWalletData({this.paymentUrl});

  factory ChargeWalletData.fromJson(Map<String, dynamic> json) =>
      _$ChargeWalletDataFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ChargeWalletDataToJson(this);
}
