import 'package:json_annotation/json_annotation.dart';

part 'reject_price_request_model.g.dart';

@JsonSerializable()
class RejectPriceRequestModel {
  RejectPriceRequestModel({required this.reason});

  factory RejectPriceRequestModel.fromJson(Map<String, dynamic> json) =>
      _$RejectPriceRequestModelFromJson(json);
  final String reason;

  Map<String, dynamic> toJson() => _$RejectPriceRequestModelToJson(this);
}
