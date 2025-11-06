// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_auction_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateAuctionResponseModel _$CreateAuctionResponseModelFromJson(
        Map<String, dynamic> json) =>
    CreateAuctionResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: json['data'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$CreateAuctionResponseModelToJson(
        CreateAuctionResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };
