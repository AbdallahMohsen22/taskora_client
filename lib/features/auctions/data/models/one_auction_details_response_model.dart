import 'package:json_annotation/json_annotation.dart';

part 'one_auction_details_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class OneAuctionDetailsResponseModel {
  final bool success;
  final String message;
  final AuctionDetailsData data;

  OneAuctionDetailsResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory OneAuctionDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$OneAuctionDetailsResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$OneAuctionDetailsResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class AuctionDetailsData {
  final int id;
  final String title;
  final num price;
  final String SKU;
  final LocationModel location;

  @JsonKey(name: 'video_path')
  final String? videoPath;

  final String status;

  @JsonKey(name: 'seller_phone')
  final String? sellerPhone;

  @JsonKey(name: 'short_description')
  final String shortDescription;

  final String description;

  @JsonKey(name: 'is_distinct')
  final int isDistinct;

  final String type;

  @JsonKey(name: 'category_id')
  final int categoryId;

  @JsonKey(name: 'user_id')
  final int userId;

  @JsonKey(name: 'created_at')
  final String createdAt;

  @JsonKey(name: 'updated_at')
  final String updatedAt;

  @JsonKey(name: 'views_number')
  final int viewsNumber;

  final AuctionModel auction;
  final List<ImageModel> images;

  @JsonKey(name: 'auction_bids')
  final List<dynamic> auctionBids;

  final CategoryModel category;
  final UserModel user;

  AuctionDetailsData({
    required this.id,
    required this.title,
    required this.price,
    required this.SKU,
    required this.location,
    this.videoPath,
    required this.status,
    this.sellerPhone,
    required this.shortDescription,
    required this.description,
    required this.isDistinct,
    required this.type,
    required this.categoryId,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    required this.viewsNumber,
    required this.auction,
    required this.images,
    required this.auctionBids,
    required this.category,
    required this.user,
  });

  factory AuctionDetailsData.fromJson(Map<String, dynamic> json) =>
      _$AuctionDetailsDataFromJson(json);

  Map<String, dynamic> toJson() => _$AuctionDetailsDataToJson(this);
}

@JsonSerializable()
class LocationModel {
  final String lat;
  @JsonKey(name: 'long')
  final String longValue;

  LocationModel({
    required this.lat,
    required this.longValue,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);

  Map<String, dynamic> toJson() => _$LocationModelToJson(this);
}

@JsonSerializable()
class AuctionModel {
  final int id;

  @JsonKey(name: 'product_id')
  final int productId;

  @JsonKey(name: 'winner_id')
  final int? winnerId;

  final String date;

  @JsonKey(name: 'start_time')
  final String startTime;

  @JsonKey(name: 'end_time')
  final String endTime;

  @JsonKey(name: 'current_price')
  final String currentPrice;

  @JsonKey(name: 'minimum_increase')
  final int minimumIncrease;

  @JsonKey(name: 'auto_start_after_end')
  final int autoStartAfterEnd;

  @JsonKey(name: 'user_product_received')
  final bool? userProductReceived;

  @JsonKey(name: 'merchant_product_received')
  final bool? merchantProductReceived;

  @JsonKey(name: 'created_at')
  final String createdAt;

  @JsonKey(name: 'updated_at')
  final String updatedAt;

  final dynamic winner;

  AuctionModel({
    required this.id,
    required this.productId,
    this.winnerId,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.currentPrice,
    required this.minimumIncrease,
    required this.autoStartAfterEnd,
    this.userProductReceived,
    this.merchantProductReceived,
    required this.createdAt,
    required this.updatedAt,
    this.winner,
  });

  factory AuctionModel.fromJson(Map<String, dynamic> json) =>
      _$AuctionModelFromJson(json);

  Map<String, dynamic> toJson() => _$AuctionModelToJson(this);
}

@JsonSerializable()
class ImageModel {
  final int id;
  final String path;

  @JsonKey(name: 'imageable_type')
  final String imageableType;

  @JsonKey(name: 'imageable_id')
  final int imageableId;

  ImageModel({
    required this.id,
    required this.path,
    required this.imageableType,
    required this.imageableId,
  });

  factory ImageModel.fromJson(Map<String, dynamic> json) =>
      _$ImageModelFromJson(json);

  Map<String, dynamic> toJson() => _$ImageModelToJson(this);
}

@JsonSerializable()
class CategoryModel {
  final int id;

  @JsonKey(name: 'name_ar')
  final String nameAr;

  @JsonKey(name: 'name_en')
  final String nameEn;

  CategoryModel({
    required this.id,
    required this.nameAr,
    required this.nameEn,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryModelToJson(this);
}

@JsonSerializable()
class UserModel {
  final int id;

  @JsonKey(name: 'first_name')
  final String firstName;

  @JsonKey(name: 'last_name')
  final String lastName;

  final String phone;

  UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.phone,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}
