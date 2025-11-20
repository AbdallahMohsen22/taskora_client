import 'package:json_annotation/json_annotation.dart';

part 'post_comment_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class PostCommentResponseModel {
  final bool? success;
  final String? message;
  final CommentData? data;

  PostCommentResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory PostCommentResponseModel.fromJson(Map<String, dynamic> json) =>
      _$PostCommentResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostCommentResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class CommentData {
  @JsonKey(name: "product_id")
  final String? productId;
  final String? comment;
  @JsonKey(name: "user_id")
  final int? userId;
  @JsonKey(name: "updated_at")
  final String? updatedAt;
  @JsonKey(name: "created_at")
  final String? createdAt;
  final int? id;
  final Product? product;
  final CommentUser? user;

  CommentData({
    this.productId,
    this.comment,
    this.userId,
    this.updatedAt,
    this.createdAt,
    this.id,
    this.product,
    this.user,
  });

  factory CommentData.fromJson(Map<String, dynamic> json) =>
      _$CommentDataFromJson(json);

  Map<String, dynamic> toJson() => _$CommentDataToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Product {
  final int? id;
  final String? title;
  final int? price;
  final String? SKU;
  final ProductLocation? location;

  @JsonKey(name: "video_path")
  final String? videoPath;

  final String? status;

  @JsonKey(name: "seller_phone")
  final String? sellerPhone;

  @JsonKey(name: "short_description")
  final String? shortDescription;

  final String? description;

  @JsonKey(name: "is_distinct")
  final int? isDistinct;

  final String? type;

  @JsonKey(name: "category_id")
  final int? categoryId;

  @JsonKey(name: "user_id")
  final int? userId;

  @JsonKey(name: "created_at")
  final String? createdAt;

  @JsonKey(name: "updated_at")
  final String? updatedAt;

  @JsonKey(name: "views_number")
  final int? viewsNumber;

  final FullUser? user;

  Product({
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
    this.user,
  });

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);

  Map<String, dynamic> toJson() => _$ProductToJson(this);
}

@JsonSerializable()
class ProductLocation {
  final String? lat;
  @JsonKey(name: "long")
  final String? longValue;

  ProductLocation({
    this.lat,
    this.longValue,
  });

  factory ProductLocation.fromJson(Map<String, dynamic> json) =>
      _$ProductLocationFromJson(json);

  Map<String, dynamic> toJson() => _$ProductLocationToJson(this);
}

@JsonSerializable(explicitToJson: true)
class FullUser {
  final int? id;
  final String? role;

  @JsonKey(name: "first_name")
  final String? firstName;

  @JsonKey(name: "last_name")
  final String? lastName;

  final String? avatar;
  final String? email;
  final String? phone;
  final String? address;

  @JsonKey(name: "email_verified_at")
  final String? emailVerifiedAt;

  final String? otp;

  @JsonKey(name: "otp_expires_at")
  final String? otpExpiresAt;

  @JsonKey(name: "fcm_device_token")
  final String? fcmDeviceToken;

  final int? status;

  @JsonKey(name: "area_id")
  final int? areaId;

  @JsonKey(name: "city_id")
  final int? cityId;

  @JsonKey(name: "district_id")
  final int? districtId;

  final UserLocation? location;

  @JsonKey(name: "last_login")
  final String? lastLogin;

  @JsonKey(name: "last_logout")
  final String? lastLogout;

  @JsonKey(name: "created_at")
  final String? createdAt;

  @JsonKey(name: "updated_at")
  final String? updatedAt;

  FullUser({
    this.id,
    this.role,
    this.firstName,
    this.lastName,
    this.avatar,
    this.email,
    this.phone,
    this.address,
    this.emailVerifiedAt,
    this.otp,
    this.otpExpiresAt,
    this.fcmDeviceToken,
    this.status,
    this.areaId,
    this.cityId,
    this.districtId,
    this.location,
    this.lastLogin,
    this.lastLogout,
    this.createdAt,
    this.updatedAt,
  });

  factory FullUser.fromJson(Map<String, dynamic> json) =>
      _$FullUserFromJson(json);

  Map<String, dynamic> toJson() => _$FullUserToJson(this);
}

@JsonSerializable()
class UserLocation {
  final double? lat;

  @JsonKey(name: "long")
  final double? longValue;

  UserLocation({
    this.lat,
    this.longValue,
  });

  factory UserLocation.fromJson(Map<String, dynamic> json) =>
      _$UserLocationFromJson(json);

  Map<String, dynamic> toJson() => _$UserLocationToJson(this);
}

@JsonSerializable()
class CommentUser {
  final int? id;

  @JsonKey(name: "first_name")
  final String? firstName;

  @JsonKey(name: "last_name")
  final String? lastName;

  CommentUser({
    this.id,
    this.firstName,
    this.lastName,
  });

  factory CommentUser.fromJson(Map<String, dynamic> json) =>
      _$CommentUserFromJson(json);

  Map<String, dynamic> toJson() => _$CommentUserToJson(this);
}
