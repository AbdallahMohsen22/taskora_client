// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_order_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReviewOrderRequestModel _$ReviewOrderRequestModelFromJson(
        Map<String, dynamic> json) =>
    ReviewOrderRequestModel(
      orderId: (json['order_id'] as num).toInt(),
      serviceQualityRating: (json['service_quality_rating'] as num).toInt(),
      punctualityRating: (json['punctuality_rating'] as num).toInt(),
      easyOfDealingRating: (json['easy_of_dealing_rating'] as num).toInt(),
      priceVsQualityRating: (json['price_vs_quality_rating'] as num).toInt(),
      generalRating: (json['general_rating'] as num).toInt(),
      review: json['review'] as String,
    );

Map<String, dynamic> _$ReviewOrderRequestModelToJson(
        ReviewOrderRequestModel instance) =>
    <String, dynamic>{
      'order_id': instance.orderId,
      'service_quality_rating': instance.serviceQualityRating,
      'punctuality_rating': instance.punctualityRating,
      'easy_of_dealing_rating': instance.easyOfDealingRating,
      'price_vs_quality_rating': instance.priceVsQualityRating,
      'general_rating': instance.generalRating,
      'review': instance.review,
    };
