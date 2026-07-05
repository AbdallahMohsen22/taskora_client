import 'package:json_annotation/json_annotation.dart';
import 'package:taskora/features/ads/data/models/get_all_advertisement_response_model.dart'
    as list_ad;

part 'one_advertisement_details_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class OneAdvertisementDetailsResponseModel {
  final bool? success;
  final String? message;
  final AdvertisementDetails? data;

  OneAdvertisementDetailsResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory OneAdvertisementDetailsResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$OneAdvertisementDetailsResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$OneAdvertisementDetailsResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class AdvertisementDetails {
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

  /// Newly added:
  final AdvertisementUser? user;
  final List<AdvertisementReview>? reviews;
  final List<AdvertisementComment>? comments;

  /// category returned null in response, but kept for completeness
  final dynamic category;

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
    this.user,
    this.reviews,
    this.comments,
    this.category,
  });

  factory AdvertisementDetails.fromJson(Map<String, dynamic> json) =>
      _$AdvertisementDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$AdvertisementDetailsToJson(this);

  list_ad.Advertisement toAdvertisement() {
    return list_ad.Advertisement(
      id: id,
      title: title,
      price: price,
      SKU: SKU,
      location: location != null
          ? list_ad.AdvertisementLocation.fromJson(location!.toJson())
          : null,
      videoPath: videoPath,
      status: status,
      sellerPhone: sellerPhone,
      shortDescription: shortDescription,
      description: description,
      isDistinct: isDistinct,
      type: type,
      categoryId: categoryId,
      userId: userId,
      createdAt: createdAt,
      updatedAt: updatedAt,
      viewsNumber: viewsNumber,
      images: images
          ?.map((img) => list_ad.AdvertisementImage.fromJson(img.toJson()))
          .toList(),
    );
  }
}

@JsonSerializable()
class AdvertisementLocation {
  final String? lat;
  final String? long;

  AdvertisementLocation({this.lat, this.long});

  factory AdvertisementLocation.fromJson(Map<String, dynamic> json) =>
      _$AdvertisementLocationFromJson(json);

  Map<String, dynamic> toJson() => _$AdvertisementLocationToJson(this);
}

@JsonSerializable()
class AdvertisementImage {
  final int? id;
  final String? path;

  @JsonKey(name: 'imageable_type')
  final String? imageableType;

  @JsonKey(name: 'imageable_id')
  final int? imageableId;

  AdvertisementImage({
    this.id,
    this.path,
    this.imageableType,
    this.imageableId,
  });

  factory AdvertisementImage.fromJson(Map<String, dynamic> json) =>
      _$AdvertisementImageFromJson(json);

  Map<String, dynamic> toJson() => _$AdvertisementImageToJson(this);
}

@JsonSerializable()
class AdvertisementUser {
  final int? id;

  @JsonKey(name: 'first_name')
  final String? firstName;

  @JsonKey(name: 'last_name')
  final String? lastName;

  final String? phone;

  AdvertisementUser({
    this.id,
    this.firstName,
    this.lastName,
    this.phone,
  });

  factory AdvertisementUser.fromJson(Map<String, dynamic> json) =>
      _$AdvertisementUserFromJson(json);

  Map<String, dynamic> toJson() => _$AdvertisementUserToJson(this);
}

@JsonSerializable(explicitToJson: true)
class AdvertisementReview {
  final int? id;
  final int? rating;
  final String? review;

  @JsonKey(name: 'user_id')
  final int? userId;

  @JsonKey(name: 'seller_id')
  final int? sellerId;

  @JsonKey(name: 'product_id')
  final int? productId;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  final AdvertisementReviewUser? user;

  AdvertisementReview({
    this.id,
    this.rating,
    this.review,
    this.userId,
    this.sellerId,
    this.productId,
    this.createdAt,
    this.updatedAt,
    this.user,
  });

  factory AdvertisementReview.fromJson(Map<String, dynamic> json) =>
      _$AdvertisementReviewFromJson(json);

  Map<String, dynamic> toJson() => _$AdvertisementReviewToJson(this);
}

@JsonSerializable()
class AdvertisementReviewUser {
  final int? id;

  @JsonKey(name: 'first_name')
  final String? firstName;

  @JsonKey(name: 'last_name')
  final String? lastName;

  final String? avatar;

  AdvertisementReviewUser({
    this.id,
    this.firstName,
    this.lastName,
    this.avatar,
  });

  factory AdvertisementReviewUser.fromJson(Map<String, dynamic> json) =>
      _$AdvertisementReviewUserFromJson(json);

  String get name {
    final first = firstName?.trim() ?? '';
    final last = lastName?.trim() ?? '';
    final full = [first, last].where((v) => v.isNotEmpty).join(' ');
    return full.isEmpty ? '—' : full;
  }

  Map<String, dynamic> toJson() => _$AdvertisementReviewUserToJson(this);
}

@JsonSerializable()
class AdvertisementComment {
  final int? id;
  final String? comment;

  @JsonKey(name: 'product_id')
  final int? productId;

  @JsonKey(name: 'user_id')
  final int? userId;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  AdvertisementComment({
    this.id,
    this.comment,
    this.productId,
    this.userId,
    this.createdAt,
    this.updatedAt,
  });

  factory AdvertisementComment.fromJson(Map<String, dynamic> json) =>
      _$AdvertisementCommentFromJson(json);

  Map<String, dynamic> toJson() => _$AdvertisementCommentToJson(this);
}
