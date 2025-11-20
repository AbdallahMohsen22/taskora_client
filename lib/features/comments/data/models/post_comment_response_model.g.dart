// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_comment_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostCommentResponseModel _$PostCommentResponseModelFromJson(
        Map<String, dynamic> json) =>
    PostCommentResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : CommentData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PostCommentResponseModelToJson(
        PostCommentResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };

CommentData _$CommentDataFromJson(Map<String, dynamic> json) => CommentData(
      productId: json['product_id'] as String?,
      comment: json['comment'] as String?,
      userId: (json['user_id'] as num?)?.toInt(),
      updatedAt: json['updated_at'] as String?,
      createdAt: json['created_at'] as String?,
      id: (json['id'] as num?)?.toInt(),
      product: json['product'] == null
          ? null
          : Product.fromJson(json['product'] as Map<String, dynamic>),
      user: json['user'] == null
          ? null
          : CommentUser.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CommentDataToJson(CommentData instance) =>
    <String, dynamic>{
      'product_id': instance.productId,
      'comment': instance.comment,
      'user_id': instance.userId,
      'updated_at': instance.updatedAt,
      'created_at': instance.createdAt,
      'id': instance.id,
      'product': instance.product?.toJson(),
      'user': instance.user?.toJson(),
    };

Product _$ProductFromJson(Map<String, dynamic> json) => Product(
      id: (json['id'] as num?)?.toInt(),
      title: json['title'] as String?,
      price: (json['price'] as num?)?.toInt(),
      SKU: json['SKU'] as String?,
      location: json['location'] == null
          ? null
          : ProductLocation.fromJson(json['location'] as Map<String, dynamic>),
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
      user: json['user'] == null
          ? null
          : FullUser.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ProductToJson(Product instance) => <String, dynamic>{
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
      'user': instance.user?.toJson(),
    };

ProductLocation _$ProductLocationFromJson(Map<String, dynamic> json) =>
    ProductLocation(
      lat: json['lat'] as String?,
      longValue: json['long'] as String?,
    );

Map<String, dynamic> _$ProductLocationToJson(ProductLocation instance) =>
    <String, dynamic>{
      'lat': instance.lat,
      'long': instance.longValue,
    };

FullUser _$FullUserFromJson(Map<String, dynamic> json) => FullUser(
      id: (json['id'] as num?)?.toInt(),
      role: json['role'] as String?,
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      avatar: json['avatar'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      address: json['address'] as String?,
      emailVerifiedAt: json['email_verified_at'] as String?,
      otp: json['otp'] as String?,
      otpExpiresAt: json['otp_expires_at'] as String?,
      fcmDeviceToken: json['fcm_device_token'] as String?,
      status: (json['status'] as num?)?.toInt(),
      areaId: (json['area_id'] as num?)?.toInt(),
      cityId: (json['city_id'] as num?)?.toInt(),
      districtId: (json['district_id'] as num?)?.toInt(),
      location: json['location'] == null
          ? null
          : UserLocation.fromJson(json['location'] as Map<String, dynamic>),
      lastLogin: json['last_login'] as String?,
      lastLogout: json['last_logout'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$FullUserToJson(FullUser instance) => <String, dynamic>{
      'id': instance.id,
      'role': instance.role,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'avatar': instance.avatar,
      'email': instance.email,
      'phone': instance.phone,
      'address': instance.address,
      'email_verified_at': instance.emailVerifiedAt,
      'otp': instance.otp,
      'otp_expires_at': instance.otpExpiresAt,
      'fcm_device_token': instance.fcmDeviceToken,
      'status': instance.status,
      'area_id': instance.areaId,
      'city_id': instance.cityId,
      'district_id': instance.districtId,
      'location': instance.location?.toJson(),
      'last_login': instance.lastLogin,
      'last_logout': instance.lastLogout,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

UserLocation _$UserLocationFromJson(Map<String, dynamic> json) => UserLocation(
      lat: (json['lat'] as num?)?.toDouble(),
      longValue: (json['long'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$UserLocationToJson(UserLocation instance) =>
    <String, dynamic>{
      'lat': instance.lat,
      'long': instance.longValue,
    };

CommentUser _$CommentUserFromJson(Map<String, dynamic> json) => CommentUser(
      id: (json['id'] as num?)?.toInt(),
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
    );

Map<String, dynamic> _$CommentUserToJson(CommentUser instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
    };
