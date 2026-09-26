import 'package:json_annotation/json_annotation.dart';

part 'get_all_orders_response_model.g.dart';

@JsonSerializable()
class GetAllOrdersResponseModel {

  GetAllOrdersResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory GetAllOrdersResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllOrdersResponseModelFromJson(json);
  final bool? success;
  final String? message;
  final OrdersData? data;

  Map<String, dynamic> toJson() => _$GetAllOrdersResponseModelToJson(this);
}

@JsonSerializable()
class OrdersData {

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

  Map<String, dynamic> toJson() => _$OrdersDataToJson(this);
}

@JsonSerializable()
class OrdersModel {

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
    this.statusLabelAr,
    this.statusLabelEn,
    this.postponedDate,
    this.postponeReason,
    this.cancellationReason,
  });

  factory OrdersModel.fromJson(Map<String, dynamic> json) =>
      _$OrdersModelFromJson(json);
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
  final Branch? branch;
  final Technician? technician;
  final OrderDetails? details;

  // The backend already computes a friendly bilingual label per status
  // (including ones like "postponed" that the client's own status-text
  // helper doesn't cover) — prefer these when present.
  @JsonKey(name: 'status_label_ar')
  final String? statusLabelAr;
  @JsonKey(name: 'status_label_en')
  final String? statusLabelEn;

  @JsonKey(name: 'postponed_date')
  final String? postponedDate;
  @JsonKey(name: 'postpone_reason')
  final String? postponeReason;
  @JsonKey(name: 'cancellation_reason')
  final String? cancellationReason;

  Map<String, dynamic> toJson() => _$OrdersModelToJson(this);
}

@JsonSerializable()
class Branch {

  Branch({this.nameAr, this.nameEn, this.id});

  factory Branch.fromJson(Map<String, dynamic> json) =>
      _$BranchFromJson(json);
  @JsonKey(name: 'name_ar')
  final String? nameAr;
  @JsonKey(name: 'name_en')
  final String? nameEn;
  final int? id;

  Map<String, dynamic> toJson() => _$BranchToJson(this);
}

@JsonSerializable()
class Technician {

  Technician({this.firstName, this.lastName, this.id, this.name});

  factory Technician.fromJson(Map<String, dynamic> json) =>
      _$TechnicianFromJson(json);
  @JsonKey(name: 'first_name')
  final String? firstName;
  @JsonKey(name: 'last_name')
  final String? lastName;
  final int? id;
  final String? name;

  Map<String, dynamic> toJson() => _$TechnicianToJson(this);
}

@JsonSerializable()
class Service {

  Service({
    this.nameAr,
    this.nameEn,
    this.id,
  });

  factory Service.fromJson(Map<String, dynamic> json) =>
      _$ServiceFromJson(json);
  @JsonKey(name: 'name_ar')
  final String? nameAr;
  @JsonKey(name: 'name_en')
  final String? nameEn;
  final int? id;

  Map<String, dynamic> toJson() => _$ServiceToJson(this);
}

@JsonSerializable()
class OrderDetails {

  OrderDetails({
    this.id,
    this.itemNumber,
    this.discountValue,
    this.addedValue,
    this.pricePerService,
    this.subTotalPrice,
    this.totalPrice,
    this.sellerEarning,
    this.acceptPrice,
    this.paymentMethod,
    this.orderId,
  });

  factory OrderDetails.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailsFromJson(json);
  final int? id;
  @JsonKey(name: 'item_number')
  final int? itemNumber;
  @JsonKey(name: 'discount_value')
  final double? discountValue;
  @JsonKey(name: 'added_value')
  final double? addedValue;
  @JsonKey(name: 'price_per_service')
  final String? pricePerService;
  @JsonKey(name: 'sub_total_price')
  final String? subTotalPrice;
  @JsonKey(name: 'total_price')
  final String? totalPrice;
  @JsonKey(name: 'seller_earning')
  final String? sellerEarning;
  @JsonKey(name: 'accept_price')
  final int? acceptPrice;
  @JsonKey(name: 'payment_method')
  final String? paymentMethod;
  @JsonKey(name: 'order_id')
  final int? orderId;

  Map<String, dynamic> toJson() => _$OrderDetailsToJson(this);
}

@JsonSerializable()
class PageLink {

  PageLink({
    this.url,
    this.label,
    this.active,
  });

  factory PageLink.fromJson(Map<String, dynamic> json) =>
      _$PageLinkFromJson(json);
  final String? url;
  final String? label;
  final bool? active;

  Map<String, dynamic> toJson() => _$PageLinkToJson(this);
}
