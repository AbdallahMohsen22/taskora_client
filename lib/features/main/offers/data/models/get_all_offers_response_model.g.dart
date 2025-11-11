// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_offers_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllOffersResponseModel _$GetAllOffersResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetAllOffersResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : OffersData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetAllOffersResponseModelToJson(
        GetAllOffersResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };

OffersData _$OffersDataFromJson(Map<String, dynamic> json) => OffersData(
      currentPage: (json['current_page'] as num?)?.toInt(),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => OfferItem.fromJson(e as Map<String, dynamic>))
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

Map<String, dynamic> _$OffersDataToJson(OffersData instance) =>
    <String, dynamic>{
      'current_page': instance.currentPage,
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'first_page_url': instance.firstPageUrl,
      'from': instance.from,
      'last_page': instance.lastPage,
      'last_page_url': instance.lastPageUrl,
      'links': instance.links?.map((e) => e.toJson()).toList(),
      'next_page_url': instance.nextPageUrl,
      'path': instance.path,
      'per_page': instance.perPage,
      'prev_page_url': instance.prevPageUrl,
      'to': instance.to,
      'total': instance.total,
    };

OfferItem _$OfferItemFromJson(Map<String, dynamic> json) => OfferItem(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      discount: (json['discount'] as num?)?.toInt(),
      type: (json['type'] as num?)?.toInt(),
      expireDate: json['expire_date'] as String?,
      usageTimes: (json['usage_times'] as num?)?.toInt(),
      usedTimes: (json['used_times'] as num?)?.toInt(),
      titleAr: json['title_ar'] as String?,
      titleEn: json['title_en'] as String?,
      descriptionAr: json['description_ar'] as String?,
      descriptionEn: json['description_en'] as String?,
      image: json['image'] as String?,
      status: (json['status'] as num?)?.toInt(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$OfferItemToJson(OfferItem instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'discount': instance.discount,
      'type': instance.type,
      'expire_date': instance.expireDate,
      'usage_times': instance.usageTimes,
      'used_times': instance.usedTimes,
      'title_ar': instance.titleAr,
      'title_en': instance.titleEn,
      'description_ar': instance.descriptionAr,
      'description_en': instance.descriptionEn,
      'image': instance.image,
      'status': instance.status,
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
