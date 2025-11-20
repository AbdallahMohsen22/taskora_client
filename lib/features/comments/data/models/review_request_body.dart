import 'package:json_annotation/json_annotation.dart';

part 'review_request_body.g.dart';

@JsonSerializable()
class ReviewRequestBody {
  final int rating;
  final String review;

  ReviewRequestBody({
    required this.rating,
    required this.review,
  });

  factory ReviewRequestBody.fromJson(Map<String, dynamic> json) =>
      _$ReviewRequestBodyFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ReviewRequestBodyToJson(this);
}
