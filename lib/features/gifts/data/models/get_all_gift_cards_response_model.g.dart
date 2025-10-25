// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_gift_cards_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllGiftCardsResponseModel _$GetAllGiftCardsResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetAllGiftCardsResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => GiftCardData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetAllGiftCardsResponseModelToJson(
        GetAllGiftCardsResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

GiftCardData _$GiftCardDataFromJson(Map<String, dynamic> json) => GiftCardData(
      id: (json['id'] as num?)?.toInt(),
      image: json['image'] as String?,
      title: json['title'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$GiftCardDataToJson(GiftCardData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'image': instance.image,
      'title': instance.title,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
