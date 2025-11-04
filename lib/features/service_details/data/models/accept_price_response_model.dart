import 'package:json_annotation/json_annotation.dart';

part 'accept_price_response_model.g.dart';

@JsonSerializable()
class AcceptPriceResponseModel {
  final bool? success;
  final String? message;
  final AcceptPriceData? data;

  AcceptPriceResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory AcceptPriceResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AcceptPriceResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$AcceptPriceResponseModelToJson(this);
}

@JsonSerializable()
class AcceptPriceData {
  @JsonKey(name: 'payment_url')
  final String? paymentUrl;

  @JsonKey(name: 'order_id')
  final int? orderId;

  AcceptPriceData({
    this.paymentUrl,
    this.orderId,
  });

  factory AcceptPriceData.fromJson(Map<String, dynamic> json) =>
      _$AcceptPriceDataFromJson(json);

  Map<String, dynamic> toJson() => _$AcceptPriceDataToJson(this);
}