import 'package:json_annotation/json_annotation.dart';

part 'user_receive_auction_response_model.g.dart';

@JsonSerializable()
class UserReceiveAuctionResponseModel {
  final bool? success;
  final String? message;
  final dynamic data;

  UserReceiveAuctionResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory UserReceiveAuctionResponseModel.fromJson(Map<String, dynamic> json) =>
      _$UserReceiveAuctionResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$UserReceiveAuctionResponseModelToJson(this);
}
