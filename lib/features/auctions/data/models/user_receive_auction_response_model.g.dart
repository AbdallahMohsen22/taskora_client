// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_receive_auction_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserReceiveAuctionResponseModel _$UserReceiveAuctionResponseModelFromJson(
        Map<String, dynamic> json) =>
    UserReceiveAuctionResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'],
    );

Map<String, dynamic> _$UserReceiveAuctionResponseModelToJson(
        UserReceiveAuctionResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };
