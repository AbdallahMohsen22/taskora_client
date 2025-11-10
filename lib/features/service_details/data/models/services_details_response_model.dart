import 'package:json_annotation/json_annotation.dart';

part 'services_details_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ServicesDetailsResponseModel {

  ServicesDetailsResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory ServicesDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ServicesDetailsResponseModelFromJson(json);
  final bool? success;
  final String? message;
  final ServicesDetailsData? data;

  Map<String, dynamic> toJson() => _$ServicesDetailsResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ServicesDetailsData {

  ServicesDetailsData({
    this.serviceDetails,
    this.nearestBranchId,
  });

  factory ServicesDetailsData.fromJson(Map<String, dynamic> json) =>
      _$ServicesDetailsDataFromJson(json);
  @JsonKey(name: 'service_details')
  final ServiceDetails? serviceDetails;

  @JsonKey(name: 'nearest_branch_id')
  final int? nearestBranchId;

  Map<String, dynamic> toJson() => _$ServicesDetailsDataToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ServiceDetails {

  ServiceDetails({
    required this.id,
    this.nameAr,
    this.nameEn,
    this.price,
    this.minutesCount,
    this.descriptionAr,
    this.descriptionEn,
    this.image,
    this.categoryId,
    this.createdAt,
    this.updatedAt,
    this.reviews,
    this.additionalPrice,
    this.orderDatailsAttribute,
  });

  factory ServiceDetails.fromJson(Map<String, dynamic> json) =>
      _$ServiceDetailsFromJson(json);
  final int id;

  @JsonKey(name: 'name_ar')
  final String? nameAr;

  @JsonKey(name: 'name_en')
  final String? nameEn;

  final String? price;

  @JsonKey(name: 'minutes_count')
  final int? minutesCount;

  @JsonKey(name: 'description_ar')
  final String? descriptionAr;

  @JsonKey(name: 'description_en')
  final String? descriptionEn;

  final String? image;

  @JsonKey(name: 'category_id')
  final int? categoryId;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  final List<dynamic>? reviews;

  final AdditionalPrice? additionalPrice;

  @JsonKey(name: 'order_datails_attribute')
  final List<OrderDetailsAttribute>? orderDatailsAttribute;

  Map<String, dynamic> toJson() => _$ServiceDetailsToJson(this);
}

@JsonSerializable()
class AdditionalPrice {

  AdditionalPrice({
    required this.id,
    this.reasonAr,
    this.reasonEn,
    this.price,
    this.branchId,
    this.serviceId,
    this.createdAt,
    this.updatedAt,
  });

  factory AdditionalPrice.fromJson(Map<String, dynamic> json) =>
      _$AdditionalPriceFromJson(json);
  final int id;

  @JsonKey(name: 'reason_ar')
  final String? reasonAr;

  @JsonKey(name: 'reason_en')
  final String? reasonEn;

  final String? price;

  @JsonKey(name: 'branch_id')
  final int? branchId;

  @JsonKey(name: 'service_id')
  final int? serviceId;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  Map<String, dynamic> toJson() => _$AdditionalPriceToJson(this);
}

@JsonSerializable()
class OrderDetailsAttribute {

  OrderDetailsAttribute({
    required this.id,
    this.nameAr,
    this.nameEn,
    this.serviceId,
  });

  factory OrderDetailsAttribute.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailsAttributeFromJson(json);
  final int id;

  @JsonKey(name: 'name_ar')
  final String? nameAr;

  @JsonKey(name: 'name_en')
  final String? nameEn;

  @JsonKey(name: 'service_id')
  final int? serviceId;

  Map<String, dynamic> toJson() => _$OrderDetailsAttributeToJson(this);
}
