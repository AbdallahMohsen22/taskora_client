// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'services_details_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ServicesDetailsResponseModel _$ServicesDetailsResponseModelFromJson(
        Map<String, dynamic> json) =>
    ServicesDetailsResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ServicesDetailsData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ServicesDetailsResponseModelToJson(
        ServicesDetailsResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };

ServicesDetailsData _$ServicesDetailsDataFromJson(Map<String, dynamic> json) =>
    ServicesDetailsData(
      serviceDetails: json['service_details'] == null
          ? null
          : ServiceDetails.fromJson(
              json['service_details'] as Map<String, dynamic>),
      nearestBranchId: (json['nearest_branch_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ServicesDetailsDataToJson(
        ServicesDetailsData instance) =>
    <String, dynamic>{
      'service_details': instance.serviceDetails?.toJson(),
      'nearest_branch_id': instance.nearestBranchId,
    };

ServiceDetails _$ServiceDetailsFromJson(Map<String, dynamic> json) =>
    ServiceDetails(
      id: (json['id'] as num).toInt(),
      nameAr: json['name_ar'] as String?,
      nameEn: json['name_en'] as String?,
      price: json['price'] as String?,
      minutesCount: (json['minutes_count'] as num?)?.toInt(),
      descriptionAr: json['description_ar'] as String?,
      descriptionEn: json['description_en'] as String?,
      image: json['image'] as String?,
      categoryId: (json['category_id'] as num?)?.toInt(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      reviews: json['reviews'] as List<dynamic>?,
      additionalPrice: json['additionalPrice'] == null
          ? null
          : AdditionalPrice.fromJson(
              json['additionalPrice'] as Map<String, dynamic>),
      orderDatailsAttribute: (json['order_datails_attribute'] as List<dynamic>?)
          ?.map(
              (e) => OrderDetailsAttribute.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ServiceDetailsToJson(ServiceDetails instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
      'price': instance.price,
      'minutes_count': instance.minutesCount,
      'description_ar': instance.descriptionAr,
      'description_en': instance.descriptionEn,
      'image': instance.image,
      'category_id': instance.categoryId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'reviews': instance.reviews,
      'additionalPrice': instance.additionalPrice?.toJson(),
      'order_datails_attribute':
          instance.orderDatailsAttribute?.map((e) => e.toJson()).toList(),
    };

AdditionalPrice _$AdditionalPriceFromJson(Map<String, dynamic> json) =>
    AdditionalPrice(
      id: (json['id'] as num).toInt(),
      reasonAr: json['reason_ar'] as String?,
      reasonEn: json['reason_en'] as String?,
      price: json['price'] as String?,
      branchId: (json['branch_id'] as num?)?.toInt(),
      serviceId: (json['service_id'] as num?)?.toInt(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$AdditionalPriceToJson(AdditionalPrice instance) =>
    <String, dynamic>{
      'id': instance.id,
      'reason_ar': instance.reasonAr,
      'reason_en': instance.reasonEn,
      'price': instance.price,
      'branch_id': instance.branchId,
      'service_id': instance.serviceId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

OrderDetailsAttribute _$OrderDetailsAttributeFromJson(
        Map<String, dynamic> json) =>
    OrderDetailsAttribute(
      id: (json['id'] as num).toInt(),
      nameAr: json['name_ar'] as String?,
      nameEn: json['name_en'] as String?,
      serviceId: (json['service_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$OrderDetailsAttributeToJson(
        OrderDetailsAttribute instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
      'service_id': instance.serviceId,
    };
