import 'package:json_annotation/json_annotation.dart';

part 'delete_comment_response_model.g.dart';

@JsonSerializable()
class DeleteCommentResponseModel {
  final bool? success;
  final String? message;
  final dynamic data; // nullable, since API returns null

  DeleteCommentResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory DeleteCommentResponseModel.fromJson(Map<String, dynamic> json) =>
      _$DeleteCommentResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$DeleteCommentResponseModelToJson(this);
}
