import 'package:json_annotation/json_annotation.dart';

part 'post_comment_request_body.g.dart';

@JsonSerializable()
class PostCommentRequestBody {
  @JsonKey(name: "product_id")
  final String productId;

  final String comment;

  PostCommentRequestBody({
    required this.productId,
    required this.comment,
  });

  factory PostCommentRequestBody.fromJson(Map<String, dynamic> json) =>
      _$PostCommentRequestBodyFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PostCommentRequestBodyToJson(this);
}
