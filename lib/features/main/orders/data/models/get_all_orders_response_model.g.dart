// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_orders_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllOrdersResponseModel _$GetAllOrdersResponseModelFromJson(
  Map<String, dynamic> json,
) => GetAllOrdersResponseModel(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : OrdersData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GetAllOrdersResponseModelToJson(
  GetAllOrdersResponseModel instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

OrdersData _$OrdersDataFromJson(Map<String, dynamic> json) => OrdersData(
  currentPage: (json['current_page'] as num?)?.toInt(),
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => OrdersModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  firstPageUrl: json['first_page_url'] as String?,
  from: (json['from'] as num?)?.toInt(),
  lastPage: (json['last_page'] as num?)?.toInt(),
  lastPageUrl: json['last_page_url'] as String?,
  links: (json['links'] as List<dynamic>?)
      ?.map((e) => PageLink.fromJson(e as Map<String, dynamic>))
      .toList(),
  nextPageUrl: json['next_page_url'] as String?,
  path: json['path'] as String?,
  perPage: (json['per_page'] as num?)?.toInt(),
  prevPageUrl: json['prev_page_url'] as String?,
  to: (json['to'] as num?)?.toInt(),
  total: (json['total'] as num?)?.toInt(),
);

Map<String, dynamic> _$OrdersDataToJson(OrdersData instance) =>
    <String, dynamic>{
      'current_page': instance.currentPage,
      'data': instance.data,
      'first_page_url': instance.firstPageUrl,
      'from': instance.from,
      'last_page': instance.lastPage,
      'last_page_url': instance.lastPageUrl,
      'links': instance.links,
      'next_page_url': instance.nextPageUrl,
      'path': instance.path,
      'per_page': instance.perPage,
      'prev_page_url': instance.prevPageUrl,
      'to': instance.to,
      'total': instance.total,
    };

OrdersModel _$OrdersModelFromJson(Map<String, dynamic> json) => OrdersModel(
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
  additionalServices: json['additional_services'] as List<dynamic>?,
  branch: json['branch'] == null
      ? null
      : Branch.fromJson(json['branch'] as Map<String, dynamic>),
  technician: json['technician'] == null
      ? null
      : Technician.fromJson(json['technician'] as Map<String, dynamic>),
  details: json['details'] == null
      ? null
      : OrderDetails.fromJson(json['details'] as Map<String, dynamic>),
  statusLabelAr: json['status_label_ar'] as String?,
  statusLabelEn: json['status_label_en'] as String?,
  postponedDate: json['postponed_date'] as String?,
  postponeReason: json['postpone_reason'] as String?,
  cancellationReason: json['cancellation_reason'] as String?,
);

Map<String, dynamic> _$OrdersModelToJson(OrdersModel instance) =>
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
      'postponed_date': instance.postponedDate,
      'postpone_reason': instance.postponeReason,
      'cancellation_reason': instance.cancellationReason,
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
  name: json['name'] as String?,
);

Map<String, dynamic> _$TechnicianToJson(Technician instance) =>
    <String, dynamic>{
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'id': instance.id,
      'name': instance.name,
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

OrderDetails _$OrderDetailsFromJson(Map<String, dynamic> json) => OrderDetails(
  id: (json['id'] as num?)?.toInt(),
  itemNumber: (json['item_number'] as num?)?.toInt(),
  discountValue: (json['discount_value'] as num?)?.toDouble(),
  addedValue: (json['added_value'] as num?)?.toDouble(),
  pricePerService: json['price_per_service'] as String?,
  subTotalPrice: json['sub_total_price'] as String?,
  totalPrice: json['total_price'] as String?,
  sellerEarning: json['seller_earning'] as String?,
  acceptPrice: (json['accept_price'] as num?)?.toInt(),
  paymentMethod: json['payment_method'] as String?,
  orderId: (json['order_id'] as num?)?.toInt(),
);

Map<String, dynamic> _$OrderDetailsToJson(OrderDetails instance) =>
    <String, dynamic>{
      'id': instance.id,
      'item_number': instance.itemNumber,
      'discount_value': instance.discountValue,
      'added_value': instance.addedValue,
      'price_per_service': instance.pricePerService,
      'sub_total_price': instance.subTotalPrice,
      'total_price': instance.totalPrice,
      'seller_earning': instance.sellerEarning,
      'accept_price': instance.acceptPrice,
      'payment_method': instance.paymentMethod,
      'order_id': instance.orderId,
    };

PageLink _$PageLinkFromJson(Map<String, dynamic> json) => PageLink(
  url: json['url'] as String?,
  label: json['label'] as String?,
  active: json['active'] as bool?,
);

Map<String, dynamic> _$PageLinkToJson(PageLink instance) => <String, dynamic>{
  'url': instance.url,
  'label': instance.label,
  'active': instance.active,
};
