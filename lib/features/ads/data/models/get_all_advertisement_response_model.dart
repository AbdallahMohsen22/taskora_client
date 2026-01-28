import 'package:json_annotation/json_annotation.dart';
import 'package:taskora/features/main/home/data/models/categories_response_model.dart';

part 'get_all_advertisement_response_model.g.dart';

@JsonSerializable()
class GetAllAdvertisementResponseModel {
  GetAllAdvertisementResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory GetAllAdvertisementResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$GetAllAdvertisementResponseModelFromJson(json);
  final bool? success;
  final String? message;
  final AdvertisementData? data;

  Map<String, dynamic> toJson() =>
      _$GetAllAdvertisementResponseModelToJson(this);
}

@JsonSerializable()
class AdvertisementData {
  AdvertisementData({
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

  factory AdvertisementData.fromJson(Map<String, dynamic> json) =>
      _$AdvertisementDataFromJson(json);
  @JsonKey(name: 'current_page')
  final int? currentPage;
  final List<Advertisement>? data;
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

  Map<String, dynamic> toJson() => _$AdvertisementDataToJson(this);
}

@JsonSerializable()
class Advertisement {
  Advertisement({
    this.id,
    this.title,
    this.price,
    this.SKU,
    this.location,
    this.videoPath,
    this.status,
    this.sellerPhone,
    this.shortDescription,
    this.description,
    this.isDistinct,
    this.type,
    this.categoryId,
    this.userId,
    this.createdAt,
    this.updatedAt,
    this.viewsNumber,
    this.images,
    this.category,
  });

  factory Advertisement.fromJson(Map<String, dynamic> json) =>
      _$AdvertisementFromJson(json);
  final int? id;
  final String? title;
  final int? price;
  final String? SKU;
  final AdvertisementLocation? location;
  @JsonKey(name: 'video_path')
  final String? videoPath;
  final String? status;
  @JsonKey(name: 'seller_phone')
  final String? sellerPhone;
  @JsonKey(name: 'short_description')
  final String? shortDescription;
  final String? description;
  @JsonKey(name: 'is_distinct')
  final int? isDistinct;
  final String? type;
  @JsonKey(name: 'category_id')
  final int? categoryId;
  @JsonKey(name: 'user_id')
  final int? userId;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @JsonKey(name: 'views_number')
  final int? viewsNumber;
  final List<AdvertisementImage>? images;
  final CategoryItem? category;

  Map<String, dynamic> toJson() => _$AdvertisementToJson(this);
}

@JsonSerializable()
class AdvertisementLocation {
  AdvertisementLocation({
    this.lat,
    this.long,
  });

  factory AdvertisementLocation.fromJson(Map<String, dynamic> json) =>
      _$AdvertisementLocationFromJson(json);
  final String? lat;
  final String? long;

  Map<String, dynamic> toJson() => _$AdvertisementLocationToJson(this);
}

@JsonSerializable()
class AdvertisementImage {
  AdvertisementImage({
    this.id,
    this.path,
    this.imageableType,
    this.imageableId,
  });

  factory AdvertisementImage.fromJson(Map<String, dynamic> json) =>
      _$AdvertisementImageFromJson(json);
  final int? id;
  final String? path;
  @JsonKey(name: 'imageable_type')
  final String? imageableType;
  @JsonKey(name: 'imageable_id')
  final int? imageableId;

  Map<String, dynamic> toJson() => _$AdvertisementImageToJson(this);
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
