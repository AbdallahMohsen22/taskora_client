// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_advertisement_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateAdvertisementResponseModel _$CreateAdvertisementResponseModelFromJson(
        Map<String, dynamic> json) =>
    CreateAdvertisementResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'],
    );

Map<String, dynamic> _$CreateAdvertisementResponseModelToJson(
        CreateAdvertisementResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };
