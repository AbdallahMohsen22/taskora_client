// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_branches_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetBranchesResponseModel _$GetBranchesResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetBranchesResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => BranchData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetBranchesResponseModelToJson(
        GetBranchesResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

BranchData _$BranchDataFromJson(Map<String, dynamic> json) => BranchData(
      id: (json['id'] as num?)?.toInt(),
      nameAr: json['name_ar'] as String?,
      nameEn: json['name_en'] as String?,
      cityId: (json['city_id'] as num?)?.toInt(),
      districtId: (json['district_id'] as num?)?.toInt(),
      location: json['location'] == null
          ? null
          : BranchLocation.fromJson(json['location'] as Map<String, dynamic>),
      maxOrders: (json['max_orders'] as num?)?.toInt(),
      city: json['city'] == null
          ? null
          : BranchCity.fromJson(json['city'] as Map<String, dynamic>),
      district: json['district'] == null
          ? null
          : BranchDistrict.fromJson(json['district'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BranchDataToJson(BranchData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
      'city_id': instance.cityId,
      'district_id': instance.districtId,
      'location': instance.location,
      'max_orders': instance.maxOrders,
      'city': instance.city,
      'district': instance.district,
    };

BranchLocation _$BranchLocationFromJson(Map<String, dynamic> json) =>
    BranchLocation(
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['lng'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$BranchLocationToJson(BranchLocation instance) =>
    <String, dynamic>{
      'lat': instance.lat,
      'lng': instance.lng,
    };

BranchCity _$BranchCityFromJson(Map<String, dynamic> json) => BranchCity(
      id: (json['id'] as num?)?.toInt(),
      nameAr: json['name_ar'] as String?,
      nameEn: json['name_en'] as String?,
    );

Map<String, dynamic> _$BranchCityToJson(BranchCity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
    };

BranchDistrict _$BranchDistrictFromJson(Map<String, dynamic> json) =>
    BranchDistrict(
      id: (json['id'] as num?)?.toInt(),
      nameAr: json['name_ar'] as String?,
      nameEn: json['name_en'] as String?,
    );

Map<String, dynamic> _$BranchDistrictToJson(BranchDistrict instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
    };
