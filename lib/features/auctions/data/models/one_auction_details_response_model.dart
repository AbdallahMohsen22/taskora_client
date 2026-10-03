import 'package:json_annotation/json_annotation.dart';
import 'package:taskora/features/auctions/data/models/get_all_auctions_response_model.dart'
    as get_all;

part 'one_auction_details_response_model.g.dart';

String? _vehicleString(Object? value) {
  final text = value?.toString().trim();
  return text == null || text.isEmpty ? null : text;
}

Object? _readVehicleDetail(Map<dynamic, dynamic> json, String key) {
  final auction = json['auction'];
  final nested = auction is Map ? auction : const <String, dynamic>{};
  return _vehicleString(json[key]) ??
      _vehicleString(nested[key]) ??
      (key == 'mileage'
          ? _vehicleString(json['kilometers']) ??
                _vehicleString(nested['kilometers'])
          : null);
}

@JsonSerializable(explicitToJson: true)
class OneAuctionDetailsResponseModel {
  OneAuctionDetailsResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory OneAuctionDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$OneAuctionDetailsResponseModelFromJson(json);

  final bool success;
  final String message;
  final AuctionDetailsData data;

  Map<String, dynamic> toJson() => _$OneAuctionDetailsResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class AuctionDetailsData {
  AuctionDetailsData({
    required this.id,
    this.title,
    this.price,
    this.SKU,
    this.location,
    required this.status,
    this.shortDescription,
    this.description,
    this.isDistinct,
    this.type,
    this.categoryId,
    this.userId,
    this.createdAt,
    this.updatedAt,
    this.viewsNumber,
    required this.auction,
    required this.images,
    required this.auctionBids,
    this.category,
    required this.user,
    required this.reviews,
    required this.comments,
    this.videoPath,
    this.sellerPhone,
    this.mileage,
    this.fuelType,
    this.transmission,
  });

  factory AuctionDetailsData.fromJson(Map<String, dynamic> json) =>
      _$AuctionDetailsDataFromJson(json);

  final int id;
  final String? title;
  final num? price;
  final String? SKU;
  final LocationModel? location;

  @JsonKey(name: 'video_path')
  final String? videoPath;

  final String status;

  @JsonKey(name: 'seller_phone')
  final String? sellerPhone;

  @JsonKey(
    name: 'mileage',
    readValue: _readVehicleDetail,
    fromJson: _vehicleString,
  )
  final String? mileage;

  @JsonKey(
    name: 'fuel_type',
    readValue: _readVehicleDetail,
    fromJson: _vehicleString,
  )
  final String? fuelType;

  @JsonKey(
    name: 'transmission',
    readValue: _readVehicleDetail,
    fromJson: _vehicleString,
  )
  final String? transmission;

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

  final AuctionModel auction;

  final List<ImageModel> images;

  @JsonKey(name: 'auction_bids')
  final List<dynamic> auctionBids;

  final CategoryModel? category;

  final UserModel user;

  final List<AuctionReviewModel> reviews;

  final List<CommentModel> comments;

  Map<String, dynamic> toJson() => _$AuctionDetailsDataToJson(this);

  get_all.Product toProduct() {
    return get_all.Product(
      id: id,
      title: title,
      price: price?.toInt(),
      SKU: SKU,
      location: location != null
          ? get_all.Location(lat: location!.lat, long: location!.longValue)
          : null,
      video_path: videoPath,
      status: status,
      seller_phone: sellerPhone,
      short_description: shortDescription,
      description: description,
      is_distinct: isDistinct,
      type: type,
      category_id: categoryId,
      user_id: userId,
      created_at: createdAt,
      updated_at: updatedAt,
      views_number: viewsNumber,
      auction: get_all.Auction(
        id: auction.id,
        product_id: auction.productId,
        winner_id: auction.winnerId,
        date: auction.date,
        start_time: auction.startTime,
        end_time: auction.endTime,
        end_date: auction.endDate,
        current_price: auction.currentPrice,
        minimum_increase: auction.minimumIncrease,
        auto_start_after_end: auction.autoStartAfterEnd,
        created_at: auction.createdAt,
        updated_at: auction.updatedAt,
      ),
      images: images
          .map(
            (img) => get_all.Image(
              id: img.id,
              path: img.path,
              imageable_type: img.imageableType,
              imageable_id: img.imageableId,
            ),
          )
          .toList(),
      category: category != null
          ? get_all.Category(
              id: category!.id,
              name_ar: category!.nameAr,
              name_en: category!.nameEn,
            )
          : null,
      user: get_all.User(
        id: user.id,
        first_name: user.firstName,
        last_name: user.lastName,
        phone: user.phone,
      ),
      auction_bids: const [],
    );
  }
}

@JsonSerializable()
class LocationModel {
  LocationModel({
    required this.lat,
    required this.longValue,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);

  final String lat;

  @JsonKey(name: 'long')
  final String longValue;

  Map<String, dynamic> toJson() => _$LocationModelToJson(this);
}

@JsonSerializable()
class AuctionModel {
  AuctionModel({
    required this.id,
    this.productId,
    this.winnerId,
    required this.date,
    required this.startTime,
    required this.endTime,
    this.endDate,
    this.currentPrice,
    this.minimumIncrease,
    this.autoStartAfterEnd,
    this.createdAt,
    this.updatedAt,
    this.userProductReceived,
    this.merchantProductReceived,
    this.winner,
  });

  factory AuctionModel.fromJson(Map<String, dynamic> json) =>
      _$AuctionModelFromJson(json);

  final int id;

  @JsonKey(name: 'product_id')
  final int? productId;

  @JsonKey(name: 'winner_id')
  final int? winnerId;

  final String date;

  @JsonKey(name: 'end_date')
  final String? endDate;

  @JsonKey(name: 'start_time')
  final String startTime;

  @JsonKey(name: 'end_time')
  final String endTime;

  @JsonKey(name: 'current_price')
  final String? currentPrice;

  @JsonKey(name: 'minimum_increase')
  final int? minimumIncrease;

  @JsonKey(name: 'auto_start_after_end')
  final int? autoStartAfterEnd;

  @JsonKey(name: 'user_product_received')
  final int? userProductReceived;

  @JsonKey(name: 'merchant_product_received')
  final int? merchantProductReceived;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  /// Populated once the auction has been bought via "buy now" or awarded at
  /// the end. A non-null [winnerId] is what marks the auction as sold.
  final AuctionWinnerModel? winner;

  Map<String, dynamic> toJson() => _$AuctionModelToJson(this);
}

@JsonSerializable()
class AuctionWinnerModel {
  AuctionWinnerModel({
    this.id,
    this.firstName,
    this.lastName,
    this.name,
  });

  factory AuctionWinnerModel.fromJson(Map<String, dynamic> json) =>
      _$AuctionWinnerModelFromJson(json);

  final int? id;

  @JsonKey(name: 'first_name')
  final String? firstName;

  @JsonKey(name: 'last_name')
  final String? lastName;

  /// The API sends a pre-joined `name`; fall back to the parts when absent.
  final String? name;

  String get displayName {
    final joined = name?.trim() ?? '';
    if (joined.isNotEmpty) return joined;
    final parts = [firstName?.trim() ?? '', lastName?.trim() ?? ''];
    final full = parts.where((v) => v.isNotEmpty).join(' ');
    return full.isEmpty ? '—' : full;
  }

  Map<String, dynamic> toJson() => _$AuctionWinnerModelToJson(this);
}

@JsonSerializable()
class ImageModel {
  ImageModel({
    required this.id,
    required this.path,
    required this.imageableType,
    required this.imageableId,
  });

  factory ImageModel.fromJson(Map<String, dynamic> json) =>
      _$ImageModelFromJson(json);

  final int id;
  final String path;

  @JsonKey(name: 'imageable_type')
  final String imageableType;

  @JsonKey(name: 'imageable_id')
  final int imageableId;

  Map<String, dynamic> toJson() => _$ImageModelToJson(this);
}

@JsonSerializable()
class CategoryModel {
  CategoryModel({
    required this.id,
    required this.nameAr,
    required this.nameEn,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);

  final int id;

  @JsonKey(name: 'name_ar')
  final String nameAr;

  @JsonKey(name: 'name_en')
  final String nameEn;

  Map<String, dynamic> toJson() => _$CategoryModelToJson(this);
}

@JsonSerializable()
class UserModel {
  UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.phone,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  final int id;

  @JsonKey(name: 'first_name')
  final String firstName;

  @JsonKey(name: 'last_name')
  final String lastName;

  final String phone;

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}

@JsonSerializable()
class AuctionReviewModel {
  AuctionReviewModel({
    required this.id,
    required this.rating,
    required this.review,
    required this.userId,
    required this.sellerId,
    required this.productId,
    required this.createdAt,
    required this.updatedAt,
    this.user,
  });

  factory AuctionReviewModel.fromJson(Map<String, dynamic> json) =>
      _$AuctionReviewModelFromJson(json);

  final int id;
  final int rating;
  final String review;

  @JsonKey(name: 'user_id')
  final int userId;

  @JsonKey(name: 'seller_id')
  final int sellerId;

  @JsonKey(name: 'product_id')
  final int productId;

  @JsonKey(name: 'created_at')
  final String createdAt;

  @JsonKey(name: 'updated_at')
  final String updatedAt;

  final ReviewUserModel? user;

  Map<String, dynamic> toJson() => _$AuctionReviewModelToJson(this);
}

@JsonSerializable()
class ReviewUserModel {
  ReviewUserModel({
    this.id,
    this.firstName,
    this.lastName,
    this.avatar,
  });

  factory ReviewUserModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewUserModelFromJson(json);

  final int? id;

  @JsonKey(name: 'first_name')
  final String? firstName;

  @JsonKey(name: 'last_name')
  final String? lastName;

  final String? avatar;

  String get name {
    final first = firstName?.trim() ?? '';
    final last = lastName?.trim() ?? '';
    final full = [first, last].where((v) => v.isNotEmpty).join(' ');
    return full.isEmpty ? '—' : full;
  }

  Map<String, dynamic> toJson() => _$ReviewUserModelToJson(this);
}

@JsonSerializable()
class CommentModel {
  CommentModel({
    required this.id,
    required this.comment,
    required this.productId,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) =>
      _$CommentModelFromJson(json);

  final int id;
  final String comment;

  @JsonKey(name: 'product_id')
  final int productId;

  @JsonKey(name: 'user_id')
  final int userId;

  @JsonKey(name: 'created_at')
  final String createdAt;

  @JsonKey(name: 'updated_at')
  final String updatedAt;

  Map<String, dynamic> toJson() => _$CommentModelToJson(this);
}
