// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'additional_services_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdditionalServicesResponseModel _$AdditionalServicesResponseModelFromJson(
        Map<String, dynamic> json) =>
    AdditionalServicesResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      data:
          AdditionalServicesData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AdditionalServicesResponseModelToJson(
        AdditionalServicesResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data.toJson(),
    };

AdditionalServicesData _$AdditionalServicesDataFromJson(
        Map<String, dynamic> json) =>
    AdditionalServicesData(
      currentPage: (json['current_page'] as num).toInt(),
      data: (json['data'] as List<dynamic>)
          .map((e) => AdditionalService.fromJson(e as Map<String, dynamic>))
          .toList(),
      firstPageUrl: json['first_page_url'] as String,
      lastPage: (json['last_page'] as num).toInt(),
      lastPageUrl: json['last_page_url'] as String,
      links: (json['links'] as List<dynamic>)
          .map((e) => AdditionalServiceLink.fromJson(e as Map<String, dynamic>))
          .toList(),
      path: json['path'] as String,
      perPage: (json['per_page'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      from: (json['from'] as num?)?.toInt(),
      nextPageUrl: json['next_page_url'] as String?,
      prevPageUrl: json['prev_page_url'] as String?,
      to: (json['to'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AdditionalServicesDataToJson(
        AdditionalServicesData instance) =>
    <String, dynamic>{
      'current_page': instance.currentPage,
      'data': instance.data.map((e) => e.toJson()).toList(),
      'first_page_url': instance.firstPageUrl,
      'from': instance.from,
      'last_page': instance.lastPage,
      'last_page_url': instance.lastPageUrl,
      'links': instance.links.map((e) => e.toJson()).toList(),
      'next_page_url': instance.nextPageUrl,
      'path': instance.path,
      'per_page': instance.perPage,
      'prev_page_url': instance.prevPageUrl,
      'to': instance.to,
      'total': instance.total,
    };

AdditionalService _$AdditionalServiceFromJson(Map<String, dynamic> json) =>
    AdditionalService(
      id: (json['id'] as num).toInt(),
      nameAr: json['name_ar'] as String,
      nameEn: json['name_en'] as String,
      status: json['status'] as String,
      price: (json['price'] as num).toDouble(),
      discount: (json['discount'] as num).toDouble(),
      priceAfterDiscount: json['price_after_discount'] as String,
      descriptionAr: json['description_ar'] as String,
      descriptionEn: json['description_en'] as String,
      isPopular: (json['is_popular'] as num).toInt(),
      categoryId: (json['category_id'] as num).toInt(),
      serviceId: (json['service_id'] as num).toInt(),
      branchId: (json['branch_id'] as num).toInt(),
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      images: (json['images'] as List<dynamic>)
          .map(
              (e) => AdditionalServiceImage.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AdditionalServiceToJson(AdditionalService instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
      'status': instance.status,
      'price': instance.price,
      'discount': instance.discount,
      'price_after_discount': instance.priceAfterDiscount,
      'description_ar': instance.descriptionAr,
      'description_en': instance.descriptionEn,
      'is_popular': instance.isPopular,
      'category_id': instance.categoryId,
      'service_id': instance.serviceId,
      'branch_id': instance.branchId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'images': instance.images.map((e) => e.toJson()).toList(),
    };

AdditionalServiceImage _$AdditionalServiceImageFromJson(
        Map<String, dynamic> json) =>
    AdditionalServiceImage(
      id: (json['id'] as num).toInt(),
      path: json['path'] as String,
      imageableType: json['imageable_type'] as String,
      imageableId: (json['imageable_id'] as num).toInt(),
    );

Map<String, dynamic> _$AdditionalServiceImageToJson(
        AdditionalServiceImage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'path': instance.path,
      'imageable_type': instance.imageableType,
      'imageable_id': instance.imageableId,
    };

AdditionalServiceLink _$AdditionalServiceLinkFromJson(
        Map<String, dynamic> json) =>
    AdditionalServiceLink(
      label: json['label'] as String,
      active: json['active'] as bool,
      url: json['url'] as String?,
    );

Map<String, dynamic> _$AdditionalServiceLinkToJson(
        AdditionalServiceLink instance) =>
    <String, dynamic>{
      'url': instance.url,
      'label': instance.label,
      'active': instance.active,
    };
