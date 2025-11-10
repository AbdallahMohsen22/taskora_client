import 'package:json_annotation/json_annotation.dart';

part 'one_advertisement_details_response_model.g.dart';

@JsonSerializable()
class OneAdvertisementDetailsResponseModel {

  OneAdvertisementDetailsResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory OneAdvertisementDetailsResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$OneAdvertisementDetailsResponseModelFromJson(json);
  final bool? success;
  final String? message;
  final AdvertisementDetails? data;

  Map<String, dynamic> toJson() =>
      _$OneAdvertisementDetailsResponseModelToJson(this);
}

@JsonSerializable()
class AdvertisementDetails {

  AdvertisementDetails({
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
  });

  factory AdvertisementDetails.fromJson(Map<String, dynamic> json) =>
      _$AdvertisementDetailsFromJson(json);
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

  Map<String, dynamic> toJson() => _$AdvertisementDetailsToJson(this);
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
