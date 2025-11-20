// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delete_comment_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeleteCommentResponseModel _$DeleteCommentResponseModelFromJson(
        Map<String, dynamic> json) =>
    DeleteCommentResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'],
    );

Map<String, dynamic> _$DeleteCommentResponseModelToJson(
        DeleteCommentResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };
