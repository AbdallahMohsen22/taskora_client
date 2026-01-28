// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_advertisement_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllAdvertisementResponseModel _$GetAllAdvertisementResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetAllAdvertisementResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : AdvertisementData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetAllAdvertisementResponseModelToJson(
        GetAllAdvertisementResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

AdvertisementData _$AdvertisementDataFromJson(Map<String, dynamic> json) =>
    AdvertisementData(
      currentPage: (json['current_page'] as num?)?.toInt(),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => Advertisement.fromJson(e as Map<String, dynamic>))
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

Map<String, dynamic> _$AdvertisementDataToJson(AdvertisementData instance) =>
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

Advertisement _$AdvertisementFromJson(Map<String, dynamic> json) =>
    Advertisement(
      id: (json['id'] as num?)?.toInt(),
      title: json['title'] as String?,
      price: (json['price'] as num?)?.toInt(),
      SKU: json['SKU'] as String?,
      location: json['location'] == null
          ? null
          : AdvertisementLocation.fromJson(
              json['location'] as Map<String, dynamic>),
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
      images: (json['images'] as List<dynamic>?)
          ?.map((e) => AdvertisementImage.fromJson(e as Map<String, dynamic>))
          .toList(),
      category: json['category'] == null
          ? null
          : CategoryItem.fromJson(json['category'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AdvertisementToJson(Advertisement instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'price': instance.price,
      'SKU': instance.SKU,
      'location': instance.location,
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
      'images': instance.images,
      'category': instance.category,
    };

AdvertisementLocation _$AdvertisementLocationFromJson(
        Map<String, dynamic> json) =>
    AdvertisementLocation(
      lat: json['lat'] as String?,
      long: json['long'] as String?,
    );

Map<String, dynamic> _$AdvertisementLocationToJson(
        AdvertisementLocation instance) =>
    <String, dynamic>{
      'lat': instance.lat,
      'long': instance.long,
    };

AdvertisementImage _$AdvertisementImageFromJson(Map<String, dynamic> json) =>
    AdvertisementImage(
      id: (json['id'] as num?)?.toInt(),
      path: json['path'] as String?,
      imageableType: json['imageable_type'] as String?,
      imageableId: (json['imageable_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AdvertisementImageToJson(AdvertisementImage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'path': instance.path,
      'imageable_type': instance.imageableType,
      'imageable_id': instance.imageableId,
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
