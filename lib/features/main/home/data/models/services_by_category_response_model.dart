import 'package:json_annotation/json_annotation.dart';

part 'services_by_category_response_model.g.dart';

@JsonSerializable()
class ServicesByCategoryResponseModel {

  ServicesByCategoryResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory ServicesByCategoryResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ServicesByCategoryResponseModelFromJson(json);
  final bool? success;
  final String? message;
  final ServicesByCategoryData? data;

  Map<String, dynamic> toJson() =>
      _$ServicesByCategoryResponseModelToJson(this);
}

@JsonSerializable()
class ServicesByCategoryData {

  ServicesByCategoryData({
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

  factory ServicesByCategoryData.fromJson(Map<String, dynamic> json) =>
      _$ServicesByCategoryDataFromJson(json);
  @JsonKey(name: 'current_page')
  final int? currentPage;
  final List<ServiceItemModel>? data;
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

  Map<String, dynamic> toJson() => _$ServicesByCategoryDataToJson(this);
}

@JsonSerializable()
class ServiceItemModel {

  ServiceItemModel({
    this.id,
    this.nameAr,
    this.nameEn,
    this.price,
    this.minutesCount,
    this.descriptionAr,
    this.descriptionEn,
    this.image,
    this.categoryId,
    this.serviceTypeId,
    this.createdAt,
    this.updatedAt,
  });

  factory ServiceItemModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceItemModelFromJson(json);
  final int? id;
  @JsonKey(name: 'name_ar')
  final String? nameAr;
  @JsonKey(name: 'name_en')
  final String? nameEn;
  final String? price;
  @JsonKey(name: 'minutes_count')
  final double? minutesCount;
  @JsonKey(name: 'description_ar')
  final String? descriptionAr;
  @JsonKey(name: 'description_en')
  final String? descriptionEn;
  final String? image;
  @JsonKey(name: 'category_id')
  final int? categoryId;
  @JsonKey(name: 'service_type_id')
  final int? serviceTypeId;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  Map<String, dynamic> toJson() => _$ServiceItemModelToJson(this);
}

@JsonSerializable()
class PageLink {

  PageLink({
    this.url,
    this.label,
    this.active,
  });

  factory PageLink.fromJson(Map<String, dynamic> json) =>
      _$PageLinkFromJson(json);
  final String? url;
  final String? label;
  final bool? active;

  Map<String, dynamic> toJson() => _$PageLinkToJson(this);
}
