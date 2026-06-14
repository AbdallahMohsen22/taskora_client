// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_service_types_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetServiceTypesResponseModel _$GetServiceTypesResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetServiceTypesResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ServiceTypeItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetServiceTypesResponseModelToJson(
        GetServiceTypesResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data?.map((e) => e.toJson()).toList(),
    };

ServiceTypeItem _$ServiceTypeItemFromJson(Map<String, dynamic> json) =>
    ServiceTypeItem(
      id: (json['id'] as num?)?.toInt(),
      nameAr: json['name_ar'] as String?,
      nameEn: json['name_en'] as String?,
      descriptionAr: json['description_ar'] as String?,
      descriptionEn: json['description_en'] as String?,
      icon: json['icon'] as String?,
      isActive: json['is_active'] as bool?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      services: (json['services'] as List<dynamic>?)
          ?.map((e) => ServiceItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ServiceTypeItemToJson(ServiceTypeItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
      'description_ar': instance.descriptionAr,
      'description_en': instance.descriptionEn,
      'icon': instance.icon,
      'is_active': instance.isActive,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'services': instance.services?.map((e) => e.toJson()).toList(),
    };
