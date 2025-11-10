import 'package:json_annotation/json_annotation.dart';

part 'order_details_response_model.g.dart';

@JsonSerializable()
class OrderDetailsResponseModel {

  OrderDetailsResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory OrderDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailsResponseModelFromJson(json);
  final bool? success;
  final String? message;
  final OrderDetailsData? data;

  Map<String, dynamic> toJson() => _$OrderDetailsResponseModelToJson(this);
}

@JsonSerializable()
class OrderDetailsData {

  OrderDetailsData({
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

  factory OrderDetailsData.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailsDataFromJson(json);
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
  final List<OrderDetailsAdditionalService>? additionalServices;
  final Branch? branch;
  final Technician? technician;
  final OrderDetailsModel? details;

  Map<String, dynamic> toJson() => _$OrderDetailsDataToJson(this);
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
class OrderDetailsAdditionalService {

  OrderDetailsAdditionalService({
    this.nameAr,
    this.nameEn,
    this.id,
    this.pivot,
  });

  factory OrderDetailsAdditionalService.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailsAdditionalServiceFromJson(json);
  @JsonKey(name: 'name_ar')
  final String? nameAr;
  @JsonKey(name: 'name_en')
  final String? nameEn;
  final int? id;
  final OrderDetailsAdditionalServicePivot? pivot;

  Map<String, dynamic> toJson() => _$OrderDetailsAdditionalServiceToJson(this);
}

@JsonSerializable()
class OrderDetailsAdditionalServicePivot {

  OrderDetailsAdditionalServicePivot({
    this.orderId,
    this.additionalServiceId,
    this.quantity,
    this.pricePerItem,
  });

  factory OrderDetailsAdditionalServicePivot.fromJson(
    Map<String, dynamic> json,
  ) => _$OrderDetailsAdditionalServicePivotFromJson(json);
  @JsonKey(name: 'order_id')
  final int? orderId;
  @JsonKey(name: 'additional_service_id')
  final int? additionalServiceId;
  final int? quantity;
  @JsonKey(name: 'price_per_item')
  final String? pricePerItem;

  Map<String, dynamic> toJson() =>
      _$OrderDetailsAdditionalServicePivotToJson(this);
}

@JsonSerializable()
class Branch {

  Branch({
    this.nameAr,
    this.nameEn,
    this.id,
  });

  factory Branch.fromJson(Map<String, dynamic> json) => _$BranchFromJson(json);
  @JsonKey(name: 'name_ar')
  final String? nameAr;
  @JsonKey(name: 'name_en')
  final String? nameEn;
  final int? id;

  Map<String, dynamic> toJson() => _$BranchToJson(this);
}

@JsonSerializable()
class Technician {

  Technician({
    this.firstName,
    this.lastName,
    this.id,
  });

  factory Technician.fromJson(Map<String, dynamic> json) =>
      _$TechnicianFromJson(json);
  @JsonKey(name: 'first_name')
  final String? firstName;
  @JsonKey(name: 'last_name')
  final String? lastName;
  final int? id;

  Map<String, dynamic> toJson() => _$TechnicianToJson(this);
}

@JsonSerializable()
class OrderDetailsModel {

  OrderDetailsModel({
    this.id,
    this.itemNumber,
    this.discountValue,
    this.addedValue,
    this.pricePerService,
    this.subTotalPrice,
    this.totalPrice,
    this.acceptPrice,
    this.paymentMethod,
    this.orderId,
  });

  factory OrderDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailsModelFromJson(json);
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
  @JsonKey(name: 'accept_price')
  final String? acceptPrice;
  @JsonKey(name: 'payment_method')
  final String? paymentMethod;
  @JsonKey(name: 'order_id')
  final int? orderId;

  Map<String, dynamic> toJson() => _$OrderDetailsModelToJson(this);
}
