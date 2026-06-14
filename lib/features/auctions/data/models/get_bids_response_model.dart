import 'package:json_annotation/json_annotation.dart';
import 'package:taskora/features/auctions/data/models/get_all_auctions_response_model.dart';

part 'get_bids_response_model.g.dart';

@JsonSerializable()
class GetBidsResponseModel {
  final bool success;
  final String message;
  final List<AuctionBid> data;

  GetBidsResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory GetBidsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetBidsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetBidsResponseModelToJson(this);
}
