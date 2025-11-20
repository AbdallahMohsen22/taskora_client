// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_comments_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetCommentsResponseModel _$GetCommentsResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetCommentsResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => CommentItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetCommentsResponseModelToJson(
        GetCommentsResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data?.map((e) => e.toJson()).toList(),
    };

CommentItem _$CommentItemFromJson(Map<String, dynamic> json) => CommentItem(
      id: (json['id'] as num?)?.toInt(),
      comment: json['comment'] as String?,
      productId: (json['product_id'] as num?)?.toInt(),
      userId: (json['user_id'] as num?)?.toInt(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      user: json['user'] == null
          ? null
          : CommentUser.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CommentItemToJson(CommentItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'comment': instance.comment,
      'product_id': instance.productId,
      'user_id': instance.userId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'user': instance.user?.toJson(),
    };

CommentUser _$CommentUserFromJson(Map<String, dynamic> json) => CommentUser(
      id: (json['id'] as num?)?.toInt(),
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
    );

Map<String, dynamic> _$CommentUserToJson(CommentUser instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
    };
