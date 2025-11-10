import 'package:json_annotation/json_annotation.dart';

part 'create_auction_response_model.g.dart';

@JsonSerializable()
class CreateAuctionResponseModel {

  CreateAuctionResponseModel({
    required this.success,
    required this.message,
    this.data,
  });

  factory CreateAuctionResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CreateAuctionResponseModelFromJson(json);
  final bool success;
  final String message;

  @JsonKey()
  final Map<String, dynamic>? data;

  Map<String, dynamic> toJson() => _$CreateAuctionResponseModelToJson(this);
}
