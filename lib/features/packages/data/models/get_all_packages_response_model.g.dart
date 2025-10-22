// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_packages_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllPackagesResponseModel _$GetAllPackagesResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetAllPackagesResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : PackagesData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetAllPackagesResponseModelToJson(
        GetAllPackagesResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

PackagesData _$PackagesDataFromJson(Map<String, dynamic> json) => PackagesData(
      currentPage: (json['current_page'] as num?)?.toInt(),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => PackageItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      firstPageUrl: json['first_page_url'] as String?,
      from: (json['from'] as num?)?.toInt(),
      lastPage: (json['last_page'] as num?)?.toInt(),
      lastPageUrl: json['last_page_url'] as String?,
      links: (json['links'] as List<dynamic>?)
          ?.map((e) => PageLink.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextPageUrl: json['next_page_url'] as String?,
      path: json['path'] as String?,
      perPage: (json['per_page'] as num?)?.toInt(),
      prevPageUrl: json['prev_page_url'] as String?,
      to: (json['to'] as num?)?.toInt(),
      total: (json['total'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PackagesDataToJson(PackagesData instance) =>
    <String, dynamic>{
      'current_page': instance.currentPage,
      'data': instance.data,
      'first_page_url': instance.firstPageUrl,
      'from': instance.from,
      'last_page': instance.lastPage,
      'last_page_url': instance.lastPageUrl,
      'links': instance.links,
      'next_page_url': instance.nextPageUrl,
      'path': instance.path,
      'per_page': instance.perPage,
      'prev_page_url': instance.prevPageUrl,
      'to': instance.to,
      'total': instance.total,
    };

PackageItem _$PackageItemFromJson(Map<String, dynamic> json) => PackageItem(
      id: (json['id'] as num?)?.toInt(),
      titleAr: json['title_ar'] as String?,
      titleEn: json['title_en'] as String?,
      type: json['type'] as String?,
      price: json['price'] as String?,
      scheduledBy: json['scheduled_by'] as String?,
      packageMode: json['package_mode'] as String?,
      image: json['image'] as String?,
      descriptionAr: json['description_ar'] as String?,
      descriptionEn: json['description_en'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      services: (json['services'] as List<dynamic>?)
          ?.map((e) => ServiceItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PackageItemToJson(PackageItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title_ar': instance.titleAr,
      'title_en': instance.titleEn,
      'type': instance.type,
      'price': instance.price,
      'scheduled_by': instance.scheduledBy,
      'package_mode': instance.packageMode,
      'image': instance.image,
      'description_ar': instance.descriptionAr,
      'description_en': instance.descriptionEn,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'services': instance.services,
    };

ServiceItem _$ServiceItemFromJson(Map<String, dynamic> json) => ServiceItem(
      id: (json['id'] as num?)?.toInt(),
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
      pivot: json['pivot'] == null
          ? null
          : Pivot.fromJson(json['pivot'] as Map<String, dynamic>),
      orderDetailsAttribute: (json['order_datails_attribute'] as List<dynamic>?)
          ?.map(
              (e) => OrderDetailsAttribute.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ServiceItemToJson(ServiceItem instance) =>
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
      'pivot': instance.pivot,
      'order_datails_attribute': instance.orderDetailsAttribute,
    };

Pivot _$PivotFromJson(Map<String, dynamic> json) => Pivot(
      packageId: (json['package_id'] as num?)?.toInt(),
      serviceId: (json['service_id'] as num?)?.toInt(),
      serviceExecutionLimit: (json['service_execution_limit'] as num?)?.toInt(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$PivotToJson(Pivot instance) => <String, dynamic>{
      'package_id': instance.packageId,
      'service_id': instance.serviceId,
      'service_execution_limit': instance.serviceExecutionLimit,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

OrderDetailsAttribute _$OrderDetailsAttributeFromJson(
        Map<String, dynamic> json) =>
    OrderDetailsAttribute(
      id: (json['id'] as num?)?.toInt(),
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

PageLink _$PageLinkFromJson(Map<String, dynamic> json) => PageLink(
      url: json['url'] as String?,
      label: json['label'] as String?,
      active: json['active'] as bool?,
    );

Map<String, dynamic> _$PageLinkToJson(PageLink instance) => <String, dynamic>{
      'url': instance.url,
      'label': instance.label,
      'active': instance.active,
    };
