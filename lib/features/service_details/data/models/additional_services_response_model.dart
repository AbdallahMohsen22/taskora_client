import 'package:json_annotation/json_annotation.dart';

part 'additional_services_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class AdditionalServicesResponseModel {

  AdditionalServicesResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory AdditionalServicesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AdditionalServicesResponseModelFromJson(json);
  final bool success;
  final String message;
  final AdditionalServicesData data;

  Map<String, dynamic> toJson() =>
      _$AdditionalServicesResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class AdditionalServicesData {

  AdditionalServicesData({
    required this.currentPage,
    required this.data,
    required this.firstPageUrl,
    required this.lastPage, required this.lastPageUrl, required this.links, required this.path, required this.perPage, required this.total, this.from,
    this.nextPageUrl,
    this.prevPageUrl,
    this.to,
  });

  factory AdditionalServicesData.fromJson(Map<String, dynamic> json) =>
      _$AdditionalServicesDataFromJson(json);
  @JsonKey(name: 'current_page')
  final int currentPage;
  final List<AdditionalService> data;
  @JsonKey(name: 'first_page_url')
  final String firstPageUrl;
  final int? from;
  @JsonKey(name: 'last_page')
  final int lastPage;
  @JsonKey(name: 'last_page_url')
  final String lastPageUrl;
  final List<AdditionalServiceLink> links;
  @JsonKey(name: 'next_page_url')
  final String? nextPageUrl;
  final String path;
  @JsonKey(name: 'per_page')
  final int perPage;
  @JsonKey(name: 'prev_page_url')
  final String? prevPageUrl;
  final int? to;
  final int total;

  Map<String, dynamic> toJson() => _$AdditionalServicesDataToJson(this);
}

@JsonSerializable(explicitToJson: true)
class AdditionalService {

  AdditionalService({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.status,
    required this.price,
    required this.discount,
    required this.priceAfterDiscount,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.isPopular,
    required this.categoryId,
    required this.serviceId,
    required this.branchId,
    required this.createdAt,
    required this.updatedAt,
    required this.images,
  });

  factory AdditionalService.fromJson(Map<String, dynamic> json) =>
      _$AdditionalServiceFromJson(json);
  final int id;
  @JsonKey(name: 'name_ar')
  final String nameAr;
  @JsonKey(name: 'name_en')
  final String nameEn;
  final String status;
  final double price;
  final double discount;
  @JsonKey(name: 'price_after_discount')
  final String priceAfterDiscount;
  @JsonKey(name: 'description_ar')
  final String descriptionAr;
  @JsonKey(name: 'description_en')
  final String descriptionEn;
  @JsonKey(name: 'is_popular')
  final int isPopular;
  @JsonKey(name: 'category_id')
  final int categoryId;
  @JsonKey(name: 'service_id')
  final int serviceId;
  @JsonKey(name: 'branch_id')
  final int branchId;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'updated_at')
  final String updatedAt;
  final List<AdditionalServiceImage> images;

  Map<String, dynamic> toJson() => _$AdditionalServiceToJson(this);
}

@JsonSerializable()
class AdditionalServiceImage {

  AdditionalServiceImage({
    required this.id,
    required this.path,
    required this.imageableType,
    required this.imageableId,
  });

  factory AdditionalServiceImage.fromJson(Map<String, dynamic> json) =>
      _$AdditionalServiceImageFromJson(json);
  final int id;
  final String path;
  @JsonKey(name: 'imageable_type')
  final String imageableType;
  @JsonKey(name: 'imageable_id')
  final int imageableId;

  Map<String, dynamic> toJson() => _$AdditionalServiceImageToJson(this);
}

@JsonSerializable()
class AdditionalServiceLink {

  AdditionalServiceLink({
    required this.label, required this.active, this.url,
  });

  factory AdditionalServiceLink.fromJson(Map<String, dynamic> json) =>
      _$AdditionalServiceLinkFromJson(json);
  final String? url;
  final String label;
  final bool active;

  Map<String, dynamic> toJson() => _$AdditionalServiceLinkToJson(this);
}
