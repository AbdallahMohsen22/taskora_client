// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_category_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductCategoryResponseModel _$ProductCategoryResponseModelFromJson(
        Map<String, dynamic> json) =>
    ProductCategoryResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => CategoryItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProductCategoryResponseModelToJson(
        ProductCategoryResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };
