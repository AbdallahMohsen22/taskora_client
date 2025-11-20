import 'package:json_annotation/json_annotation.dart';

part 'place_bid_request_body.g.dart';

@JsonSerializable()
class PlaceBidRequestBody {
  final int amount;

  PlaceBidRequestBody({
    required this.amount,
  });

  factory PlaceBidRequestBody.fromJson(Map<String, dynamic> json) =>
      _$PlaceBidRequestBodyFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PlaceBidRequestBodyToJson(this);
}
