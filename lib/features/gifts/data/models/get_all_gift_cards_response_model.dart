import 'package:json_annotation/json_annotation.dart';

part 'get_all_gift_cards_response_model.g.dart';

@JsonSerializable()
class GetAllGiftCardsResponseModel {
  final bool? success;
  final String? message;
  final List<GiftCardData>? data;

  GetAllGiftCardsResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory GetAllGiftCardsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllGiftCardsResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetAllGiftCardsResponseModelToJson(this);
}

@JsonSerializable()
class GiftCardData {
  final int? id;
  final String? image;
  final String? title;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  GiftCardData({
    this.id,
    this.image,
    this.title,
    this.createdAt,
    this.updatedAt,
  });

  factory GiftCardData.fromJson(Map<String, dynamic> json) =>
      _$GiftCardDataFromJson(json);

  Map<String, dynamic> toJson() => _$GiftCardDataToJson(this);
}
