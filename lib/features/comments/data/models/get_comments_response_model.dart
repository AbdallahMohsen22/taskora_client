import 'package:json_annotation/json_annotation.dart';

part 'get_comments_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetCommentsResponseModel {
  final bool? success;
  final String? message;
  final List<CommentItem>? data;

  GetCommentsResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory GetCommentsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetCommentsResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetCommentsResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class CommentItem {
  final int? id;
  final String? comment;

  @JsonKey(name: "product_id")
  final int? productId;

  @JsonKey(name: "user_id")
  final int? userId;

  @JsonKey(name: "created_at")
  final String? createdAt;

  @JsonKey(name: "updated_at")
  final String? updatedAt;

  final CommentUser? user;

  CommentItem({
    this.id,
    this.comment,
    this.productId,
    this.userId,
    this.createdAt,
    this.updatedAt,
    this.user,
  });

  factory CommentItem.fromJson(Map<String, dynamic> json) =>
      _$CommentItemFromJson(json);

  Map<String, dynamic> toJson() =>
      _$CommentItemToJson(this);
}

@JsonSerializable()
class CommentUser {
  final int? id;

  @JsonKey(name: "first_name")
  final String? firstName;

  @JsonKey(name: "last_name")
  final String? lastName;

  CommentUser({
    this.id,
    this.firstName,
    this.lastName,
  });

  factory CommentUser.fromJson(Map<String, dynamic> json) =>
      _$CommentUserFromJson(json);

  Map<String, dynamic> toJson() =>
      _$CommentUserToJson(this);
}
