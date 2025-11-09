import 'package:json_annotation/json_annotation.dart';

part 'get_all_services_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllServicesResponseModel {
  final bool? success;
  final String? message;
  final ServicesData? data;

  GetAllServicesResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory GetAllServicesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllServicesResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllServicesResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ServicesData {
  @JsonKey(name: 'current_page')
  final int? currentPage;
  final List<ServiceItem>? data;

  @JsonKey(name: 'first_page_url')
  final String? firstPageUrl;

  final int? from;

  @JsonKey(name: 'last_page')
  final int? lastPage;

  @JsonKey(name: 'last_page_url')
  final String? lastPageUrl;

  final List<ServiceLink>? links;

  @JsonKey(name: 'next_page_url')
  final String? nextPageUrl;

  final String? path;

  @JsonKey(name: 'per_page')
  final int? perPage;

  @JsonKey(name: 'prev_page_url')
  final String? prevPageUrl;

  final int? to;
  final int? total;

  ServicesData({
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

  factory ServicesData.fromJson(Map<String, dynamic> json) =>
      _$ServicesDataFromJson(json);

  Map<String, dynamic> toJson() => _$ServicesDataToJson(this);
}

@JsonSerializable(explicitToJson: true)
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

  final Category? category;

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
    this.category,
  });

  factory ServiceItem.fromJson(Map<String, dynamic> json) =>
      _$ServiceItemFromJson(json);

  Map<String, dynamic> toJson() => _$ServiceItemToJson(this);
}

@JsonSerializable()
class Category {
  final int? id;

  @JsonKey(name: 'name_ar')
  final String? nameAr;

  @JsonKey(name: 'name_en')
  final String? nameEn;

  Category({
    this.id,
    this.nameAr,
    this.nameEn,
  });

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryToJson(this);
}

@JsonSerializable()
class ServiceLink {
  final String? url;
  final String? label;
  final bool? active;

  ServiceLink({
    this.url,
    this.label,
    this.active,
  });

  factory ServiceLink.fromJson(Map<String, dynamic> json) =>
      _$ServiceLinkFromJson(json);

  Map<String, dynamic> toJson() => _$ServiceLinkToJson(this);
}
