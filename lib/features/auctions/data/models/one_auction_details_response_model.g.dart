// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'one_auction_details_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OneAuctionDetailsResponseModel _$OneAuctionDetailsResponseModelFromJson(
  Map<String, dynamic> json,
) => OneAuctionDetailsResponseModel(
  success: json['success'] as bool,
  message: json['message'] as String,
  data: AuctionDetailsData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$OneAuctionDetailsResponseModelToJson(
  OneAuctionDetailsResponseModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data.toJson(),
};

AuctionDetailsData _$AuctionDetailsDataFromJson(Map<String, dynamic> json) =>
    AuctionDetailsData(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String?,
      price: json['price'] as num?,
      SKU: json['SKU'] as String?,
      location: json['location'] == null
          ? null
          : LocationModel.fromJson(json['location'] as Map<String, dynamic>),
      status: json['status'] as String,
      shortDescription: json['short_description'] as String?,
      description: json['description'] as String?,
      isDistinct: (json['is_distinct'] as num?)?.toInt(),
      type: json['type'] as String?,
      categoryId: (json['category_id'] as num?)?.toInt(),
      userId: (json['user_id'] as num?)?.toInt(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      viewsNumber: (json['views_number'] as num?)?.toInt(),
      auction: AuctionModel.fromJson(json['auction'] as Map<String, dynamic>),
      images: (json['images'] as List<dynamic>)
          .map((e) => ImageModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      auctionBids: json['auction_bids'] as List<dynamic>,
      category: json['category'] == null
          ? null
          : CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
      reviews: (json['reviews'] as List<dynamic>)
          .map((e) => AuctionReviewModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      comments: (json['comments'] as List<dynamic>)
          .map((e) => CommentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      videoPath: json['video_path'] as String?,
      sellerPhone: json['seller_phone'] as String?,
      mileage: _vehicleString(_readVehicleDetail(json, 'mileage')),
      fuelType: _vehicleString(_readVehicleDetail(json, 'fuel_type')),
      transmission: _vehicleString(_readVehicleDetail(json, 'transmission')),
    );

Map<String, dynamic> _$AuctionDetailsDataToJson(AuctionDetailsData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'price': instance.price,
      'SKU': instance.SKU,
      'location': instance.location?.toJson(),
      'video_path': instance.videoPath,
      'status': instance.status,
      'seller_phone': instance.sellerPhone,
      'mileage': instance.mileage,
      'fuel_type': instance.fuelType,
      'transmission': instance.transmission,
      'short_description': instance.shortDescription,
      'description': instance.description,
      'is_distinct': instance.isDistinct,
      'type': instance.type,
      'category_id': instance.categoryId,
      'user_id': instance.userId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'views_number': instance.viewsNumber,
      'auction': instance.auction.toJson(),
      'images': instance.images.map((e) => e.toJson()).toList(),
      'auction_bids': instance.auctionBids,
      'category': instance.category?.toJson(),
      'user': instance.user.toJson(),
      'reviews': instance.reviews.map((e) => e.toJson()).toList(),
      'comments': instance.comments.map((e) => e.toJson()).toList(),
    };

LocationModel _$LocationModelFromJson(Map<String, dynamic> json) =>
    LocationModel(
      lat: json['lat'] as String,
      longValue: json['long'] as String,
    );

Map<String, dynamic> _$LocationModelToJson(LocationModel instance) =>
    <String, dynamic>{'lat': instance.lat, 'long': instance.longValue};

AuctionModel _$AuctionModelFromJson(Map<String, dynamic> json) => AuctionModel(
  id: (json['id'] as num).toInt(),
  productId: (json['product_id'] as num?)?.toInt(),
  winnerId: (json['winner_id'] as num?)?.toInt(),
  date: json['date'] as String,
  startTime: json['start_time'] as String,
  endTime: json['end_time'] as String,
  endDate: json['end_date'] as String?,
  currentPrice: json['current_price'] as String?,
  minimumIncrease: (json['minimum_increase'] as num?)?.toInt(),
  autoStartAfterEnd: (json['auto_start_after_end'] as num?)?.toInt(),
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
  userProductReceived: (json['user_product_received'] as num?)?.toInt(),
  merchantProductReceived: (json['merchant_product_received'] as num?)?.toInt(),
  winner: json['winner'] == null
      ? null
      : AuctionWinnerModel.fromJson(json['winner'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AuctionModelToJson(AuctionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'product_id': instance.productId,
      'winner_id': instance.winnerId,
      'date': instance.date,
      'end_date': instance.endDate,
      'start_time': instance.startTime,
      'end_time': instance.endTime,
      'current_price': instance.currentPrice,
      'minimum_increase': instance.minimumIncrease,
      'auto_start_after_end': instance.autoStartAfterEnd,
      'user_product_received': instance.userProductReceived,
      'merchant_product_received': instance.merchantProductReceived,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'winner': instance.winner,
    };

AuctionWinnerModel _$AuctionWinnerModelFromJson(Map<String, dynamic> json) =>
    AuctionWinnerModel(
      id: (json['id'] as num?)?.toInt(),
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      name: json['name'] as String?,
    );

Map<String, dynamic> _$AuctionWinnerModelToJson(AuctionWinnerModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'name': instance.name,
    };

ImageModel _$ImageModelFromJson(Map<String, dynamic> json) => ImageModel(
  id: (json['id'] as num).toInt(),
  path: json['path'] as String,
  imageableType: json['imageable_type'] as String,
  imageableId: (json['imageable_id'] as num).toInt(),
);

Map<String, dynamic> _$ImageModelToJson(ImageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'path': instance.path,
      'imageable_type': instance.imageableType,
      'imageable_id': instance.imageableId,
    };

CategoryModel _$CategoryModelFromJson(Map<String, dynamic> json) =>
    CategoryModel(
      id: (json['id'] as num).toInt(),
      nameAr: json['name_ar'] as String,
      nameEn: json['name_en'] as String,
    );

Map<String, dynamic> _$CategoryModelToJson(CategoryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_ar': instance.nameAr,
      'name_en': instance.nameEn,
    };

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  id: (json['id'] as num).toInt(),
  firstName: json['first_name'] as String,
  lastName: json['last_name'] as String,
  phone: json['phone'] as String,
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'id': instance.id,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'phone': instance.phone,
};

AuctionReviewModel _$AuctionReviewModelFromJson(Map<String, dynamic> json) =>
    AuctionReviewModel(
      id: (json['id'] as num).toInt(),
      rating: (json['rating'] as num).toInt(),
      review: json['review'] as String,
      userId: (json['user_id'] as num).toInt(),
      sellerId: (json['seller_id'] as num).toInt(),
      productId: (json['product_id'] as num).toInt(),
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      user: json['user'] == null
          ? null
          : ReviewUserModel.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AuctionReviewModelToJson(AuctionReviewModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'rating': instance.rating,
      'review': instance.review,
      'user_id': instance.userId,
      'seller_id': instance.sellerId,
      'product_id': instance.productId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'user': instance.user,
    };

ReviewUserModel _$ReviewUserModelFromJson(Map<String, dynamic> json) =>
    ReviewUserModel(
      id: (json['id'] as num?)?.toInt(),
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      avatar: json['avatar'] as String?,
    );

Map<String, dynamic> _$ReviewUserModelToJson(ReviewUserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'avatar': instance.avatar,
    };

CommentModel _$CommentModelFromJson(Map<String, dynamic> json) => CommentModel(
  id: (json['id'] as num).toInt(),
  comment: json['comment'] as String,
  productId: (json['product_id'] as num).toInt(),
  userId: (json['user_id'] as num).toInt(),
  createdAt: json['created_at'] as String,
  updatedAt: json['updated_at'] as String,
);

Map<String, dynamic> _$CommentModelToJson(CommentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'comment': instance.comment,
      'product_id': instance.productId,
      'user_id': instance.userId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
