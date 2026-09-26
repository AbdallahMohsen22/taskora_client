import 'package:json_annotation/json_annotation.dart';

part 'reject_price_response_model.g.dart';

@JsonSerializable()
class RejectPriceResponseModel {
  RejectPriceResponseModel({this.success, this.message, this.data});

  factory RejectPriceResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RejectPriceResponseModelFromJson(json);
  final bool? success;
  final String? message;
  final dynamic data;

  Map<String, dynamic> toJson() => _$RejectPriceResponseModelToJson(this);
}
