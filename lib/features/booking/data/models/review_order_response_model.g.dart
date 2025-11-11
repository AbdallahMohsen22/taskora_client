// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_order_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReviewOrderResponseModel _$ReviewOrderResponseModelFromJson(
        Map<String, dynamic> json) =>
    ReviewOrderResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: json['data'],
    );

Map<String, dynamic> _$ReviewOrderResponseModelToJson(
        ReviewOrderResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };
