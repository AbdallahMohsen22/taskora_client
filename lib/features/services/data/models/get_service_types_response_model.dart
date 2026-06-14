import 'package:json_annotation/json_annotation.dart';

import 'package:taskora/features/services/data/models/get_all_services_response_model.dart';

part 'get_service_types_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetServiceTypesResponseModel {
  GetServiceTypesResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory GetServiceTypesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetServiceTypesResponseModelFromJson(json);

  final bool? success;
  final String? message;
  final List<ServiceTypeItem>? data;

  Map<String, dynamic> toJson() => _$GetServiceTypesResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ServiceTypeItem {
  ServiceTypeItem({
    this.id,
    this.nameAr,
    this.nameEn,
    this.descriptionAr,
    this.descriptionEn,
    this.icon,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.services,
  });

  factory ServiceTypeItem.fromJson(Map<String, dynamic> json) =>
      _$ServiceTypeItemFromJson(json);

  final int? id;

  @JsonKey(name: 'name_ar')
  final String? nameAr;

  @JsonKey(name: 'name_en')
  final String? nameEn;

  @JsonKey(name: 'description_ar')
  final String? descriptionAr;

  @JsonKey(name: 'description_en')
  final String? descriptionEn;

  final String? icon;

  @JsonKey(name: 'is_active')
  final bool? isActive;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  final List<ServiceItem>? services;

  Map<String, dynamic> toJson() => _$ServiceTypeItemToJson(this);
}
