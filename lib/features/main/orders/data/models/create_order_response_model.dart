import 'package:json_annotation/json_annotation.dart';

part 'create_order_response_model.g.dart';

@JsonSerializable()
class CreateOrderResponseModel {

  CreateOrderResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory CreateOrderResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CreateOrderResponseModelFromJson(json);
  final bool? success;
  final String? message;
  final CreateOrderData? data;

  Map<String, dynamic> toJson() => _$CreateOrderResponseModelToJson(this);
}

@JsonSerializable()
class CreateOrderData {

  CreateOrderData({
    this.paymentUrl,
    this.orderId,
  });

  factory CreateOrderData.fromJson(Map<String, dynamic> json) =>
      _$CreateOrderDataFromJson(json);
  @JsonKey(name: 'payment_url')
  final String? paymentUrl;

  @JsonKey(name: 'order_id')
  final int? orderId;

  Map<String, dynamic> toJson() => _$CreateOrderDataToJson(this);
}
