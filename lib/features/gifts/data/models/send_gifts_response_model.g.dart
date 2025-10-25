// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_gifts_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendGiftsResponseModel _$SendGiftsResponseModelFromJson(
        Map<String, dynamic> json) =>
    SendGiftsResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: json['data'],
    );

Map<String, dynamic> _$SendGiftsResponseModelToJson(
        SendGiftsResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };
