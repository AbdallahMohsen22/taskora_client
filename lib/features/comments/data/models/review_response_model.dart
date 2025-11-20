import 'package:json_annotation/json_annotation.dart';

part 'review_response_model.g.dart';

@JsonSerializable()
class ReviewResponseModel {
  final bool? success;
  final String? message;
  final dynamic data; // nullable because API returns null

  ReviewResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory ReviewResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ReviewResponseModelToJson(this);
}
