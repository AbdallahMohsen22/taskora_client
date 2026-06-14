// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_bids_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetBidsResponseModel _$GetBidsResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetBidsResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => AuctionBid.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetBidsResponseModelToJson(
        GetBidsResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };
