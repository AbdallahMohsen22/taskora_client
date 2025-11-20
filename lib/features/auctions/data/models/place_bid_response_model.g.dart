// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'place_bid_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlaceBidResponseModel _$PlaceBidResponseModelFromJson(
        Map<String, dynamic> json) =>
    PlaceBidResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      errors: json['errors'] as String?,
    );

Map<String, dynamic> _$PlaceBidResponseModelToJson(
        PlaceBidResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'errors': instance.errors,
    };
