import 'package:json_annotation/json_annotation.dart';

part 'get_all_orders_response_model.g.dart';

@JsonSerializable()
class GetAllOrdersResponseModel {
  final bool? success;
  final String? message;
  final OrdersData? data;

  GetAllOrdersResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory GetAllOrdersResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllOrdersResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllOrdersResponseModelToJson(this);
}

@JsonSerializable()
class OrdersData {
  @JsonKey(name: 'current_page')
  final int? currentPage;
  final List<OrdersModel>? data;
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

  OrdersData({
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

  factory OrdersData.fromJson(Map<String, dynamic> json) =>
      _$OrdersDataFromJson(json);

  Map<String, dynamic> toJson() => _$OrdersDataToJson(this);
}

@JsonSerializable()
class OrdersModel {
  final int? id;
  @JsonKey(name: 'order_number')
  final int? orderNumber;
  @JsonKey(name: 'is_paid')
  final int? isPaid;
  @JsonKey(name: 'is_scheduled')
  final int? isScheduled;
  @JsonKey(name: 'start_date')
  final String? startDate;
  @JsonKey(name: 'end_date')
  final String? endDate;
  @JsonKey(name: 'service_id')
  final int? serviceId;
  @JsonKey(name: 'branch_id')
  final int? branchId;
  @JsonKey(name: 'technician_id')
  final int? technicianId;
  @JsonKey(name: 'user_id')
  final int? userId;
  final String? status;
  final String? type;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @JsonKey(name: 'order_details_attributes_value')
  final List<dynamic>? orderDetailsAttributesValue;
  final Service? service;
  @JsonKey(name: 'additional_services')
  final List<dynamic>? additionalServices;
  final dynamic branch;
  final dynamic technician;
  final OrderDetails? details;

  OrdersModel({
    this.id,
    this.orderNumber,
    this.isPaid,
    this.isScheduled,
    this.startDate,
    this.endDate,
    this.serviceId,
    this.branchId,
    this.technicianId,
    this.userId,
    this.status,
    this.type,
    this.createdAt,
    this.updatedAt,
    this.orderDetailsAttributesValue,
    this.service,
    this.additionalServices,
    this.branch,
    this.technician,
    this.details,
  });

  factory OrdersModel.fromJson(Map<String, dynamic> json) => _$OrdersModelFromJson(json);

  Map<String, dynamic> toJson() => _$OrdersModelToJson(this);
}

@JsonSerializable()
class Service {
  @JsonKey(name: 'name_ar')
  final String? nameAr;
  @JsonKey(name: 'name_en')
  final String? nameEn;
  final int? id;

  Service({
    this.nameAr,
    this.nameEn,
    this.id,
  });

  factory Service.fromJson(Map<String, dynamic> json) =>
      _$ServiceFromJson(json);

  Map<String, dynamic> toJson() => _$ServiceToJson(this);
}

// @JsonSerializable()
// class Branch {
//   // Since branch is null in the provided JSON, we'll keep it minimal
//   // Add fields as needed when you have actual branch data
//   final int? id;
//   final String? name;
//   final String? address;
//
//   Branch({
//     this.id,
//     this.name,
//     this.address,
//   });
//
//   factory Branch.fromJson(Map<String, dynamic> json) => _$BranchFromJson(json);
//
//   Map<String, dynamic> toJson() => _$BranchToJson(this);
// }

// @JsonSerializable()
// class Technician {
//   // Since technician is null in the provided JSON, we'll keep it minimal
//   // Add fields as needed when you have actual technician data
//   final int? id;
//   final String? name;
//   final String? email;
//
//   Technician({
//     this.id,
//     this.name,
//     this.email,
//   });
//
//   factory Technician.fromJson(Map<String, dynamic> json) =>
//       _$TechnicianFromJson(json);
//
//   Map<String, dynamic> toJson() => _$TechnicianToJson(this);
// }

@JsonSerializable()
class OrderDetails {
  final int? id;
  @JsonKey(name: 'package_subscription_id')
  final int? packageSubscriptionId;
  @JsonKey(name: 'order_id')
  final int? orderId;
  final Subscription? subscription;

  OrderDetails({
    this.id,
    this.packageSubscriptionId,
    this.orderId,
    this.subscription,
  });

  factory OrderDetails.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$OrderDetailsToJson(this);
}

@JsonSerializable()
class Subscription {
  final int? id;
  @JsonKey(name: 'package_id')
  final int? packageId;
  final Package? package;

  Subscription({
    this.id,
    this.packageId,
    this.package,
  });

  factory Subscription.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionFromJson(json);

  Map<String, dynamic> toJson() => _$SubscriptionToJson(this);
}

@JsonSerializable()
class Package {
  final int? id;
  @JsonKey(name: 'title_ar')
  final String? titleAr;
  @JsonKey(name: 'title_en')
  final String? titleEn;
  final String? type;
  final String? price;
  @JsonKey(name: 'scheduled_by')
  final String? scheduledBy;
  @JsonKey(name: 'package_mode')
  final String? packageMode;
  final String? image;
  @JsonKey(name: 'description_ar')
  final String? descriptionAr;
  @JsonKey(name: 'description_en')
  final String? descriptionEn;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  Package({
    this.id,
    this.titleAr,
    this.titleEn,
    this.type,
    this.price,
    this.scheduledBy,
    this.packageMode,
    this.image,
    this.descriptionAr,
    this.descriptionEn,
    this.createdAt,
    this.updatedAt,
  });

  factory Package.fromJson(Map<String, dynamic> json) =>
      _$PackageFromJson(json);

  Map<String, dynamic> toJson() => _$PackageToJson(this);
}

@JsonSerializable()
class PageLink {
  final String? url;
  final String? label;
  final bool? active;

  PageLink({
    this.url,
    this.label,
    this.active,
  });

  factory PageLink.fromJson(Map<String, dynamic> json) =>
      _$PageLinkFromJson(json);

  Map<String, dynamic> toJson() => _$PageLinkToJson(this);
}

// @JsonSerializable()
// class OrderDetailsAttributesValue {
//   // Since this is an empty array in the JSON, create a basic class
//   // Add fields as needed when you have actual data structure
//   final String? key;
//   final dynamic value;
//
//   OrderDetailsAttributesValue({
//     this.key,
//     this.value,
//   });
//
//   factory OrderDetailsAttributesValue.fromJson(Map<String, dynamic> json) =>
//       _$OrderDetailsAttributesValueFromJson(json);
//
//   Map<String, dynamic> toJson() => _$OrderDetailsAttributesValueToJson(this);
// }
//
// @JsonSerializable()
// class AdditionalService {
//   // Since this is an empty array in the JSON, create a basic class
//   // Add fields as needed when you have actual data structure
//   final int? id;
//   final String? name;
//   final String? price;
//
//   AdditionalService({
//     this.id,
//     this.name,
//     this.price,
//   });
//
//   factory AdditionalService.fromJson(Map<String, dynamic> json) =>
//       _$AdditionalServiceFromJson(json);
//
//   Map<String, dynamic> toJson() => _$AdditionalServiceToJson(this);
// }