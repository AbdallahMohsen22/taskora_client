import 'package:json_annotation/json_annotation.dart';

part 'accept_price_request_model.g.dart';

@JsonSerializable()
class AcceptPriceRequestModel {
  AcceptPriceRequestModel({required this.paymentMethod});

  factory AcceptPriceRequestModel.fromJson(Map<String, dynamic> json) =>
      _$AcceptPriceRequestModelFromJson(json);

  // 'online' or 'cash'.
  @JsonKey(name: 'payment_method')
  final String paymentMethod;

  Map<String, dynamic> toJson() => _$AcceptPriceRequestModelToJson(this);
}
