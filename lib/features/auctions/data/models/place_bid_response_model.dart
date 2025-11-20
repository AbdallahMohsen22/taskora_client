import 'package:json_annotation/json_annotation.dart';

part 'place_bid_response_model.g.dart';

@JsonSerializable()
class PlaceBidResponseModel {
  final bool success;
  final String message;
  final String? errors;

  PlaceBidResponseModel({
    required this.success,
    required this.message,
    this.errors,
  });

  factory PlaceBidResponseModel.fromJson(Map<String, dynamic> json) =>
      _$PlaceBidResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PlaceBidResponseModelToJson(this);
}
