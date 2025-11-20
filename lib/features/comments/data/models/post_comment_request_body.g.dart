// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_comment_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostCommentRequestBody _$PostCommentRequestBodyFromJson(
        Map<String, dynamic> json) =>
    PostCommentRequestBody(
      productId: json['product_id'] as String,
      comment: json['comment'] as String,
    );

Map<String, dynamic> _$PostCommentRequestBodyToJson(
        PostCommentRequestBody instance) =>
    <String, dynamic>{
      'product_id': instance.productId,
      'comment': instance.comment,
    };
