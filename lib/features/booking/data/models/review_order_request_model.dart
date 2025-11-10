import 'package:json_annotation/json_annotation.dart';

part 'review_order_request_model.g.dart';

@JsonSerializable()
class ReviewOrderRequestModel {

  ReviewOrderRequestModel({
    required this.orderId,
    required this.serviceQualityRating,
    required this.punctualityRating,
    required this.easyOfDealingRating,
    required this.priceVsQualityRating,
    required this.generalRating,
    required this.review,
  });

  factory ReviewOrderRequestModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewOrderRequestModelFromJson(json);
  @JsonKey(name: 'order_id')
  final int orderId;

  @JsonKey(name: 'service_quality_rating')
  final int serviceQualityRating;

  @JsonKey(name: 'punctuality_rating')
  final int punctualityRating;

  @JsonKey(name: 'easy_of_dealing_rating')
  final int easyOfDealingRating;

  @JsonKey(name: 'price_vs_quality_rating')
  final int priceVsQualityRating;

  @JsonKey(name: 'general_rating')
  final int generalRating;

  final String review;

  Map<String, dynamic> toJson() => _$ReviewOrderRequestModelToJson(this);
}
