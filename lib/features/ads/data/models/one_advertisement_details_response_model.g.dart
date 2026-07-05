// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'one_advertisement_details_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OneAdvertisementDetailsResponseModel
    _$OneAdvertisementDetailsResponseModelFromJson(Map<String, dynamic> json) =>
        OneAdvertisementDetailsResponseModel(
          success: json['success'] as bool?,
          message: json['message'] as String?,
          data: json['data'] == null
              ? null
              : AdvertisementDetails.fromJson(
                  json['data'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$OneAdvertisementDetailsResponseModelToJson(
        OneAdvertisementDetailsResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };

AdvertisementDetails _$AdvertisementDetailsFromJson(
        Map<String, dynamic> json) =>
    AdvertisementDetails(
      id: (json['id'] as num?)?.toInt(),
      title: json['title'] as String?,
      price: (json['price'] as num?)?.toInt(),
      SKU: json['SKU'] as String?,
      location: json['location'] == null
          ? null
          : AdvertisementLocation.fromJson(
              json['location'] as Map<String, dynamic>),
      videoPath: json['video_path'] as String?,
      status: json['status'] as String?,
      sellerPhone: json['seller_phone'] as String?,
      shortDescription: json['short_description'] as String?,
      description: json['description'] as String?,
      isDistinct: (json['is_distinct'] as num?)?.toInt(),
      type: json['type'] as String?,
      categoryId: (json['category_id'] as num?)?.toInt(),
      userId: (json['user_id'] as num?)?.toInt(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      viewsNumber: (json['views_number'] as num?)?.toInt(),
      images: (json['images'] as List<dynamic>?)
          ?.map((e) => AdvertisementImage.fromJson(e as Map<String, dynamic>))
          .toList(),
      user: json['user'] == null
          ? null
          : AdvertisementUser.fromJson(json['user'] as Map<String, dynamic>),
      reviews: (json['reviews'] as List<dynamic>?)
          ?.map((e) => AdvertisementReview.fromJson(e as Map<String, dynamic>))
          .toList(),
      comments: (json['comments'] as List<dynamic>?)
          ?.map((e) => AdvertisementComment.fromJson(e as Map<String, dynamic>))
          .toList(),
      category: json['category'],
    );

Map<String, dynamic> _$AdvertisementDetailsToJson(
        AdvertisementDetails instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'price': instance.price,
      'SKU': instance.SKU,
      'location': instance.location?.toJson(),
      'video_path': instance.videoPath,
      'status': instance.status,
      'seller_phone': instance.sellerPhone,
      'short_description': instance.shortDescription,
      'description': instance.description,
      'is_distinct': instance.isDistinct,
      'type': instance.type,
      'category_id': instance.categoryId,
      'user_id': instance.userId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'views_number': instance.viewsNumber,
      'images': instance.images?.map((e) => e.toJson()).toList(),
      'user': instance.user?.toJson(),
      'reviews': instance.reviews?.map((e) => e.toJson()).toList(),
      'comments': instance.comments?.map((e) => e.toJson()).toList(),
      'category': instance.category,
    };

AdvertisementLocation _$AdvertisementLocationFromJson(
        Map<String, dynamic> json) =>
    AdvertisementLocation(
      lat: json['lat'] as String?,
      long: json['long'] as String?,
    );

Map<String, dynamic> _$AdvertisementLocationToJson(
        AdvertisementLocation instance) =>
    <String, dynamic>{
      'lat': instance.lat,
      'long': instance.long,
    };

AdvertisementImage _$AdvertisementImageFromJson(Map<String, dynamic> json) =>
    AdvertisementImage(
      id: (json['id'] as num?)?.toInt(),
      path: json['path'] as String?,
      imageableType: json['imageable_type'] as String?,
      imageableId: (json['imageable_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AdvertisementImageToJson(AdvertisementImage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'path': instance.path,
      'imageable_type': instance.imageableType,
      'imageable_id': instance.imageableId,
    };

AdvertisementUser _$AdvertisementUserFromJson(Map<String, dynamic> json) =>
    AdvertisementUser(
      id: (json['id'] as num?)?.toInt(),
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      phone: json['phone'] as String?,
    );

Map<String, dynamic> _$AdvertisementUserToJson(AdvertisementUser instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'phone': instance.phone,
    };

AdvertisementReview _$AdvertisementReviewFromJson(Map<String, dynamic> json) =>
    AdvertisementReview(
      id: (json['id'] as num?)?.toInt(),
      rating: (json['rating'] as num?)?.toInt(),
      review: json['review'] as String?,
      userId: (json['user_id'] as num?)?.toInt(),
      sellerId: (json['seller_id'] as num?)?.toInt(),
      productId: (json['product_id'] as num?)?.toInt(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      user: json['user'] == null
          ? null
          : AdvertisementReviewUser.fromJson(
              json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AdvertisementReviewToJson(
        AdvertisementReview instance) =>
    <String, dynamic>{
      'id': instance.id,
      'rating': instance.rating,
      'review': instance.review,
      'user_id': instance.userId,
      'seller_id': instance.sellerId,
      'product_id': instance.productId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'user': instance.user?.toJson(),
    };

AdvertisementReviewUser _$AdvertisementReviewUserFromJson(
        Map<String, dynamic> json) =>
    AdvertisementReviewUser(
      id: (json['id'] as num?)?.toInt(),
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      avatar: json['avatar'] as String?,
    );

Map<String, dynamic> _$AdvertisementReviewUserToJson(
        AdvertisementReviewUser instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'avatar': instance.avatar,
    };

AdvertisementComment _$AdvertisementCommentFromJson(
        Map<String, dynamic> json) =>
    AdvertisementComment(
      id: (json['id'] as num?)?.toInt(),
      comment: json['comment'] as String?,
      productId: (json['product_id'] as num?)?.toInt(),
      userId: (json['user_id'] as num?)?.toInt(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$AdvertisementCommentToJson(
        AdvertisementComment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'comment': instance.comment,
      'product_id': instance.productId,
      'user_id': instance.userId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
