import 'package:json_annotation/json_annotation.dart';

part 'get_all_offers_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllOffersResponseModel {
  final bool? success;
  final String? message;
  final OffersData? data;

  GetAllOffersResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory GetAllOffersResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllOffersResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllOffersResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class OffersData {
  @JsonKey(name: 'current_page')
  final int? currentPage;
  final List<OfferItem>? data;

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

  OffersData({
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

  factory OffersData.fromJson(Map<String, dynamic> json) =>
      _$OffersDataFromJson(json);

  Map<String, dynamic> toJson() => _$OffersDataToJson(this);
}

@JsonSerializable()
class OfferItem {
  final int? id;
  final String? name;
  final int? discount;
  final int? type;
  @JsonKey(name: 'expire_date')
  final String? expireDate;
  @JsonKey(name: 'usage_times')
  final int? usageTimes;
  @JsonKey(name: 'used_times')
  final int? usedTimes;
  @JsonKey(name: 'title_ar')
  final String? titleAr;
  @JsonKey(name: 'title_en')
  final String? titleEn;
  @JsonKey(name: 'description_ar')
  final String? descriptionAr;
  @JsonKey(name: 'description_en')
  final String? descriptionEn;
  final String? image;
  final int? status;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  OfferItem({
    this.id,
    this.name,
    this.discount,
    this.type,
    this.expireDate,
    this.usageTimes,
    this.usedTimes,
    this.titleAr,
    this.titleEn,
    this.descriptionAr,
    this.descriptionEn,
    this.image,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory OfferItem.fromJson(Map<String, dynamic> json) =>
      _$OfferItemFromJson(json);

  Map<String, dynamic> toJson() => _$OfferItemToJson(this);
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
