import 'package:json_annotation/json_annotation.dart';

part 'get_received_gifts_response_model.g.dart';

@JsonSerializable()
class GetReceivedGiftsResponseModel {
  final bool? success;
  final String? message;
  final ReceivedGiftsData? data;

  GetReceivedGiftsResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory GetReceivedGiftsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetReceivedGiftsResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetReceivedGiftsResponseModelToJson(this);
}

@JsonSerializable()
class ReceivedGiftsData {
  @JsonKey(name: 'current_page')
  final int? currentPage;
  final List<ReceivedGiftItem>? data;
  @JsonKey(name: 'first_page_url')
  final String? firstPageUrl;
  final int? from;
  @JsonKey(name: 'last_page')
  final int? lastPage;
  @JsonKey(name: 'last_page_url')
  final String? lastPageUrl;
  final List<PaginationLink>? links;
  @JsonKey(name: 'next_page_url')
  final String? nextPageUrl;
  final String? path;
  @JsonKey(name: 'per_page')
  final int? perPage;
  @JsonKey(name: 'prev_page_url')
  final String? prevPageUrl;
  final int? to;
  final int? total;

  ReceivedGiftsData({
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

  factory ReceivedGiftsData.fromJson(Map<String, dynamic> json) =>
      _$ReceivedGiftsDataFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ReceivedGiftsDataToJson(this);
}

@JsonSerializable()
class ReceivedGiftItem {
  final int? id;
  @JsonKey(name: 'first_name')
  final String? firstName;
  @JsonKey(name: 'last_name')
  final String? lastName;
  final String? phone;
  final String? amount;
  @JsonKey(name: 'card_id')
  final int? cardId;
  @JsonKey(name: 'sender_id')
  final int? senderId;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  final GiftCard? card;

  ReceivedGiftItem({
    this.id,
    this.firstName,
    this.lastName,
    this.phone,
    this.amount,
    this.cardId,
    this.senderId,
    this.createdAt,
    this.updatedAt,
    this.card,
  });

  factory ReceivedGiftItem.fromJson(Map<String, dynamic> json) =>
      _$ReceivedGiftItemFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ReceivedGiftItemToJson(this);
}

@JsonSerializable()
class GiftCard {
  final int? id;
  final String? image;
  final String? title;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  GiftCard({
    this.id,
    this.image,
    this.title,
    this.createdAt,
    this.updatedAt,
  });

  factory GiftCard.fromJson(Map<String, dynamic> json) =>
      _$GiftCardFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GiftCardToJson(this);
}

@JsonSerializable()
class PaginationLink {
  final String? url;
  final String? label;
  final bool? active;

  PaginationLink({
    this.url,
    this.label,
    this.active,
  });

  factory PaginationLink.fromJson(Map<String, dynamic> json) =>
      _$PaginationLinkFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PaginationLinkToJson(this);
}
