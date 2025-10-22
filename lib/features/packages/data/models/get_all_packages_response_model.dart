import 'package:json_annotation/json_annotation.dart';

part 'get_all_packages_response_model.g.dart';

@JsonSerializable()
class GetAllPackagesResponseModel {
  final bool? success;
  final String? message;
  final PackagesData? data;

  GetAllPackagesResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory GetAllPackagesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllPackagesResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllPackagesResponseModelToJson(this);
}

@JsonSerializable()
class PackagesData {
  @JsonKey(name: 'current_page')
  final int? currentPage;
  final List<PackageItem>? data;
  @JsonKey(name: 'first_page_url')
  final String? firstPageUrl;
  final int? from;
  @JsonKey(name: 'last_page')
  final int? lastPage;
  @JsonKey(name: 'last_page_url')
  final String? lastPageUrl;
  final List<PageLink>? links;
  @JsonKey(name: 'next_page_url')
  final String? nextPageUrl;
  final String? path;
  @JsonKey(name: 'per_page')
  final int? perPage;
  @JsonKey(name: 'prev_page_url')
  final String? prevPageUrl;
  final int? to;
  final int? total;

  PackagesData({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  factory PackagesData.fromJson(Map<String, dynamic> json) =>
      _$PackagesDataFromJson(json);

  Map<String, dynamic> toJson() => _$PackagesDataToJson(this);
}

@JsonSerializable()
class PackageItem {
  final int? id;
  @JsonKey(name: 'title_ar')
  final String? titleAr;
  @JsonKey(name: 'title_en')
  final String? titleEn;
  final String? type;
  final String? price;
  @JsonKey(name: 'scheduled_by')
  final String? scheduledBy;
  @JsonKey(name: 'package_mode')
  final String? packageMode;
  final String? image;
  @JsonKey(name: 'description_ar')
  final String? descriptionAr;
  @JsonKey(name: 'description_en')
  final String? descriptionEn;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  final List<ServiceItem>? services;

  PackageItem({
    this.id,
    this.titleAr,
    this.titleEn,
    this.type,
    this.price,
    this.scheduledBy,
    this.packageMode,
    this.image,
    this.descriptionAr,
    this.descriptionEn,
    this.createdAt,
    this.updatedAt,
    this.services,
  });

  factory PackageItem.fromJson(Map<String, dynamic> json) =>
      _$PackageItemFromJson(json);

  Map<String, dynamic> toJson() => _$PackageItemToJson(this);
}

@JsonSerializable()
class ServiceItem {
  final int? id;
  @JsonKey(name: 'name_ar')
  final String? nameAr;
  @JsonKey(name: 'name_en')
  final String? nameEn;
  final String? price;
  @JsonKey(name: 'minutes_count')
  final int? minutesCount;
  @JsonKey(name: 'description_ar')
  final String? descriptionAr;
  @JsonKey(name: 'description_en')
  final String? descriptionEn;
  final String? image;
  @JsonKey(name: 'category_id')
  final int? categoryId;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  final Pivot? pivot;
  @JsonKey(name: 'order_datails_attribute')
  final List<OrderDetailsAttribute>? orderDetailsAttribute;

  ServiceItem({
    this.id,
    this.nameAr,
    this.nameEn,
    this.price,
    this.minutesCount,
    this.descriptionAr,
    this.descriptionEn,
    this.image,
    this.categoryId,
    this.createdAt,
    this.updatedAt,
    this.pivot,
    this.orderDetailsAttribute,
  });

  factory ServiceItem.fromJson(Map<String, dynamic> json) =>
      _$ServiceItemFromJson(json);

  Map<String, dynamic> toJson() => _$ServiceItemToJson(this);
}

@JsonSerializable()
class Pivot {
  @JsonKey(name: 'package_id')
  final int? packageId;
  @JsonKey(name: 'service_id')
  final int? serviceId;
  @JsonKey(name: 'service_execution_limit')
  final int? serviceExecutionLimit;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  Pivot({
    this.packageId,
    this.serviceId,
    this.serviceExecutionLimit,
    this.createdAt,
    this.updatedAt,
  });

  factory Pivot.fromJson(Map<String, dynamic> json) => _$PivotFromJson(json);

  Map<String, dynamic> toJson() => _$PivotToJson(this);
}

@JsonSerializable()
class OrderDetailsAttribute {
  final int? id;
  @JsonKey(name: 'name_ar')
  final String? nameAr;
  @JsonKey(name: 'name_en')
  final String? nameEn;
  @JsonKey(name: 'service_id')
  final int? serviceId;

  OrderDetailsAttribute({
    this.id,
    this.nameAr,
    this.nameEn,
    this.serviceId,
  });

  factory OrderDetailsAttribute.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailsAttributeFromJson(json);

  Map<String, dynamic> toJson() => _$OrderDetailsAttributeToJson(this);
}

@JsonSerializable()
class PageLink {
  final String? url;
  final String? label;
  final bool? active;

  PageLink({
    this.url,
    this.label,
    this.active,
  });

  factory PageLink.fromJson(Map<String, dynamic> json) =>
      _$PageLinkFromJson(json);

  Map<String, dynamic> toJson() => _$PageLinkToJson(this);
}
