import 'package:json_annotation/json_annotation.dart';

part 'accept_price_response_model.g.dart';

// This backend has repeatedly sent numeric fields as either a JSON number or
// a numeric string across different endpoints — coerce instead of a direct
// cast so a future type flip degrades to a best-effort value, not a crash.
num? _numFromJson(Object? value) {
  if (value == null) return null;
  if (value is num) return value;
  return num.tryParse(value.toString());
}

Object? _numToJson(num? value) => value;

@JsonSerializable(explicitToJson: true)
class AcceptPriceResponseModel {
  AcceptPriceResponseModel({this.success, this.message, this.data});

  factory AcceptPriceResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AcceptPriceResponseModelFromJson(json);
  final bool? success;
  final String? message;
  final AcceptPriceData? data;

  Map<String, dynamic> toJson() => _$AcceptPriceResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class AcceptPriceData {
  AcceptPriceData({
    this.orderId,
    this.totalPrice,
    this.paymentMethod,
    this.isPaid,
    this.paymentUrl,
  });

  factory AcceptPriceData.fromJson(Map<String, dynamic> json) =>
      _$AcceptPriceDataFromJson(json);

  @JsonKey(name: 'order_id')
  final int? orderId;

  @JsonKey(name: 'total_price', fromJson: _numFromJson, toJson: _numToJson)
  final num? totalPrice;

  @JsonKey(name: 'payment_method')
  final String? paymentMethod;

  @JsonKey(name: 'is_paid')
  final bool? isPaid;

  // Present (and needs to be opened in a web view) when payment_method is
  // 'online'; absent/null for 'cash'.
  @JsonKey(name: 'payment_url')
  final String? paymentUrl;

  Map<String, dynamic> toJson() => _$AcceptPriceDataToJson(this);
}
