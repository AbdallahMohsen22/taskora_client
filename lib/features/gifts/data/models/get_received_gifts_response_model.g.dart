// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_received_gifts_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetReceivedGiftsResponseModel _$GetReceivedGiftsResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetReceivedGiftsResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : ReceivedGiftsData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetReceivedGiftsResponseModelToJson(
        GetReceivedGiftsResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

ReceivedGiftsData _$ReceivedGiftsDataFromJson(Map<String, dynamic> json) =>
    ReceivedGiftsData(
      currentPage: (json['current_page'] as num?)?.toInt(),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ReceivedGiftItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      firstPageUrl: json['first_page_url'] as String?,
      from: (json['from'] as num?)?.toInt(),
      lastPage: (json['last_page'] as num?)?.toInt(),
      lastPageUrl: json['last_page_url'] as String?,
      links: (json['links'] as List<dynamic>?)
          ?.map((e) => PaginationLink.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextPageUrl: json['next_page_url'] as String?,
      path: json['path'] as String?,
      perPage: (json['per_page'] as num?)?.toInt(),
      prevPageUrl: json['prev_page_url'] as String?,
      to: (json['to'] as num?)?.toInt(),
      total: (json['total'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ReceivedGiftsDataToJson(ReceivedGiftsData instance) =>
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

ReceivedGiftItem _$ReceivedGiftItemFromJson(Map<String, dynamic> json) =>
    ReceivedGiftItem(
      id: (json['id'] as num?)?.toInt(),
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      phone: json['phone'] as String?,
      amount: json['amount'] as String?,
      cardId: (json['card_id'] as num?)?.toInt(),
      senderId: (json['sender_id'] as num?)?.toInt(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      card: json['card'] == null
          ? null
          : GiftCard.fromJson(json['card'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ReceivedGiftItemToJson(ReceivedGiftItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'phone': instance.phone,
      'amount': instance.amount,
      'card_id': instance.cardId,
      'sender_id': instance.senderId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'card': instance.card,
    };

GiftCard _$GiftCardFromJson(Map<String, dynamic> json) => GiftCard(
      id: (json['id'] as num?)?.toInt(),
      image: json['image'] as String?,
      title: json['title'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$GiftCardToJson(GiftCard instance) => <String, dynamic>{
      'id': instance.id,
      'image': instance.image,
      'title': instance.title,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

PaginationLink _$PaginationLinkFromJson(Map<String, dynamic> json) =>
    PaginationLink(
      url: json['url'] as String?,
      label: json['label'] as String?,
      active: json['active'] as bool?,
    );

Map<String, dynamic> _$PaginationLinkToJson(PaginationLink instance) =>
    <String, dynamic>{
      'url': instance.url,
      'label': instance.label,
      'active': instance.active,
    };
