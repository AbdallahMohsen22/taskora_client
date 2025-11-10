import 'package:json_annotation/json_annotation.dart';

part 'review_order_response_model.g.dart';

@JsonSerializable()
class ReviewOrderResponseModel {

  ReviewOrderResponseModel({
    required this.success,
    required this.message,
    this.data,
  });

  factory ReviewOrderResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewOrderResponseModelFromJson(json);
  final bool success;
  final String message;
  final dynamic data;

  Map<String, dynamic> toJson() => _$ReviewOrderResponseModelToJson(this);
}
