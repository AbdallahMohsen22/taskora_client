// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_details_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderDetailsResponseModel _$OrderDetailsResponseModelFromJson(
  Map<String, dynamic> json,
) => OrderDetailsResponseModel(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : OrderDetailsData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$OrderDetailsResponseModelToJson(
  OrderDetailsResponseModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

OrderDetailsData _$OrderDetailsDataFromJson(Map<String, dynamic> json) =>
    OrderDetailsData(
      id: (json['id'] as num?)?.toInt(),
      orderNumber: (json['order_number'] as num?)?.toInt(),
      isPaid: (json['is_paid'] as num?)?.toInt(),
      isScheduled: (json['is_scheduled'] as num?)?.toInt(),
      startDate: json['start_date'] as String?,
      endDate: json['end_date'] as String?,
      serviceId: (json['service_id'] as num?)?.toInt(),
      branchId: (json['branch_id'] as num?)?.toInt(),
      technicianId: (json['technician_id'] as num?)?.toInt(),
      userId: (json['user_id'] as num?)?.toInt(),
      status: json['status'] as String?,
      type: json['type'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      orderDetailsAttributesValue:
          json['order_details_attributes_value'] as List<dynamic>?,
      service: json['service'] == null
          ? null
          : Service.fromJson(json['service'] as Map<String, dynamic>),
      additionalServices: (json['additional_services'] as List<dynamic>?)
          ?.map(
            (e) => OrderDetailsAdditionalService.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
      branch: json['branch'] == null
          ? null
          : Branch.fromJson(json['branch'] as Map<String, dynamic>),
      technician: json['technician'] == null
          ? null
          : Technician.fromJson(json['technician'] as Map<String, dynamic>),
      details: json['details'] == null
          ? null
          : OrderDetailsModel.fromJson(json['details'] as Map<String, dynamic>),
      statusLabelAr: json['status_label_ar'] as String?,
      statusLabelEn: json['status_label_en'] as String?,
      cancellationReason: json['cancellation_reason'] as String?,
      postponedDate: json['postponed_date'] as String?,
      postponeReason: json['postpone_reason'] as String?,
      canAcceptPrice: json['can_accept_price'] as bool?,
      canRejectPrice: json['can_reject_price'] as bool?,
      isPriceAccepted: json['accept_price'] as bool?,
    );

Map<String, dynamic> _$OrderDetailsDataToJson(OrderDetailsData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'order_number': instance.orderNumber,
      'is_paid': instance.isPaid,
      'is_scheduled': instance.isScheduled,
      'start_date': instance.startDate,
      'end_date': instance.endDate,
      'service_id': instance.serviceId,
      'branch_id': instance.branchId,
      'technician_id': instance.technicianId,
      'user_id': instance.userId,
      'status': instance.status,
      'type': instance.type,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'order_details_attributes_value': instance.orderDetailsAttributesValue,
      'service': instance.service,
      'additional_services': instance.additionalServices,
      'branch': instance.branch,
      'technician': instance.technician,
      'details': instance.details,
      'status_label_ar': instance.statusLabelAr,
      'status_label_en': instance.statusLabelEn,
      'cancellation_reason': instance.cancellationReason,
      'postponed_date': instance.postponedDate,
      'postpone_reason': instance.postponeReason,
      'can_accept_price': instance.canAcceptPrice,
      'can_reject_price': instance.canRejectPrice,
      'accept_price': instance.isPriceAccepted,
    };

Service _$ServiceFromJson(Map<String, dynamic> json) => Service(
  nameAr: json['name_ar'] as String?,
  nameEn: json['name_en'] as String?,
  id: (json['id'] as num?)?.toInt(),
);

Map<String, dynamic> _$ServiceToJson(Service instance) => <String, dynamic>{
  'name_ar': instance.nameAr,
  'name_en': instance.nameEn,
  'id': instance.id,
};

OrderDetailsAdditionalService _$OrderDetailsAdditionalServiceFromJson(
  Map<String, dynamic> json,
) => OrderDetailsAdditionalService(
  nameAr: json['name_ar'] as String?,
  nameEn: json['name_en'] as String?,
  id: (json['id'] as num?)?.toInt(),
  pivot: json['pivot'] == null
      ? null
      : OrderDetailsAdditionalServicePivot.fromJson(
          json['pivot'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$OrderDetailsAdditionalServiceToJson(
  OrderDetailsAdditionalService instance,
) => <String, dynamic>{
  'name_ar': instance.nameAr,
  'name_en': instance.nameEn,
  'id': instance.id,
  'pivot': instance.pivot,
};

OrderDetailsAdditionalServicePivot _$OrderDetailsAdditionalServicePivotFromJson(
  Map<String, dynamic> json,
) => OrderDetailsAdditionalServicePivot(
  orderId: (json['order_id'] as num?)?.toInt(),
  additionalServiceId: (json['additional_service_id'] as num?)?.toInt(),
  quantity: (json['quantity'] as num?)?.toInt(),
  pricePerItem: json['price_per_item'] as String?,
);

Map<String, dynamic> _$OrderDetailsAdditionalServicePivotToJson(
  OrderDetailsAdditionalServicePivot instance,
) => <String, dynamic>{
  'order_id': instance.orderId,
  'additional_service_id': instance.additionalServiceId,
  'quantity': instance.quantity,
  'price_per_item': instance.pricePerItem,
};

Branch _$BranchFromJson(Map<String, dynamic> json) => Branch(
  nameAr: json['name_ar'] as String?,
  nameEn: json['name_en'] as String?,
  id: (json['id'] as num?)?.toInt(),
);

Map<String, dynamic> _$BranchToJson(Branch instance) => <String, dynamic>{
  'name_ar': instance.nameAr,
  'name_en': instance.nameEn,
  'id': instance.id,
};

Technician _$TechnicianFromJson(Map<String, dynamic> json) => Technician(
  firstName: json['first_name'] as String?,
  lastName: json['last_name'] as String?,
  id: (json['id'] as num?)?.toInt(),
  phone: json['phone'] as String?,
);

Map<String, dynamic> _$TechnicianToJson(Technician instance) =>
    <String, dynamic>{
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'id': instance.id,
      'phone': instance.phone,
    };

OrderDetailsModel _$OrderDetailsModelFromJson(Map<String, dynamic> json) =>
    OrderDetailsModel(
      id: (json['id'] as num?)?.toInt(),
      itemNumber: (json['item_number'] as num?)?.toInt(),
      discountValue: (json['discount_value'] as num?)?.toDouble(),
      addedValue: (json['added_value'] as num?)?.toDouble(),
      pricePerService: json['price_per_service'] as String?,
      subTotalPrice: json['sub_total_price'] as String?,
      totalPrice: json['total_price'] as String?,
      acceptPrice: _stringFromJson(json['accept_price']),
      paymentMethod: json['payment_method'] as String?,
      orderId: (json['order_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$OrderDetailsModelToJson(OrderDetailsModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'item_number': instance.itemNumber,
      'discount_value': instance.discountValue,
      'added_value': instance.addedValue,
      'price_per_service': instance.pricePerService,
      'sub_total_price': instance.subTotalPrice,
      'total_price': instance.totalPrice,
      'accept_price': _stringToJson(instance.acceptPrice),
      'payment_method': instance.paymentMethod,
      'order_id': instance.orderId,
    };
