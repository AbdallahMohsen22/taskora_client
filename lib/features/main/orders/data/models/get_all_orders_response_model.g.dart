// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_orders_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllOrdersResponseModel _$GetAllOrdersResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetAllOrdersResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : OrdersData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetAllOrdersResponseModelToJson(
        GetAllOrdersResponseModel instance) =>
    <String, dynamic>{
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
      branch: json['branch'],
      technician: json['technician'],
      details: json['details'] == null
          ? null
          : OrderDetails.fromJson(json['details'] as Map<String, dynamic>),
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
      packageSubscriptionId: (json['package_subscription_id'] as num?)?.toInt(),
      orderId: (json['order_id'] as num?)?.toInt(),
      subscription: json['subscription'] == null
          ? null
          : Subscription.fromJson(json['subscription'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OrderDetailsToJson(OrderDetails instance) =>
    <String, dynamic>{
      'id': instance.id,
      'package_subscription_id': instance.packageSubscriptionId,
      'order_id': instance.orderId,
      'subscription': instance.subscription,
    };

Subscription _$SubscriptionFromJson(Map<String, dynamic> json) => Subscription(
      id: (json['id'] as num?)?.toInt(),
      packageId: (json['package_id'] as num?)?.toInt(),
      package: json['package'] == null
          ? null
          : Package.fromJson(json['package'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SubscriptionToJson(Subscription instance) =>
    <String, dynamic>{
      'id': instance.id,
      'package_id': instance.packageId,
      'package': instance.package,
    };

Package _$PackageFromJson(Map<String, dynamic> json) => Package(
      id: (json['id'] as num?)?.toInt(),
      titleAr: json['title_ar'] as String?,
      titleEn: json['title_en'] as String?,
      type: json['type'] as String?,
      price: json['price'] as String?,
      scheduledBy: json['scheduled_by'] as String?,
      packageMode: json['package_mode'] as String?,
      image: json['image'] as String?,
      descriptionAr: json['description_ar'] as String?,
      descriptionEn: json['description_en'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$PackageToJson(Package instance) => <String, dynamic>{
      'id': instance.id,
      'title_ar': instance.titleAr,
      'title_en': instance.titleEn,
      'type': instance.type,
      'price': instance.price,
      'scheduled_by': instance.scheduledBy,
      'package_mode': instance.packageMode,
      'image': instance.image,
      'description_ar': instance.descriptionAr,
      'description_en': instance.descriptionEn,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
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
