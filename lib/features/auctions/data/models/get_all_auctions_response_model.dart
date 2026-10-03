import 'package:json_annotation/json_annotation.dart';

part 'get_all_auctions_response_model.g.dart';

@JsonSerializable()
class GetAllAuctionsResponseModel {

  GetAllAuctionsResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory GetAllAuctionsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllAuctionsResponseModelFromJson(json);
  final bool? success;
  final String? message;
  final AuctionData? data;

  Map<String, dynamic> toJson() => _$GetAllAuctionsResponseModelToJson(this);
}

@JsonSerializable()
class AuctionData {

  AuctionData({
    this.current_page,
    this.data,
    this.first_page_url,
    this.from,
    this.last_page,
    this.last_page_url,
    this.links,
    this.next_page_url,
    this.path,
    this.per_page,
    this.prev_page_url,
    this.to,
    this.total,
  });

  factory AuctionData.fromJson(Map<String, dynamic> json) =>
      _$AuctionDataFromJson(json);
  @JsonKey(fromJson: _intFromJson)
  final int? current_page;
  final List<Product>? data;
  final String? first_page_url;
  @JsonKey(fromJson: _intFromJson)
  final int? from;
  @JsonKey(fromJson: _intFromJson)
  final int? last_page;
  final String? last_page_url;
  final List<Link>? links;
  final String? next_page_url;
  final String? path;
  @JsonKey(fromJson: _intFromJson)
  final int? per_page;
  final String? prev_page_url;
  @JsonKey(fromJson: _intFromJson)
  final int? to;
  @JsonKey(fromJson: _intFromJson)
  final int? total;

  Map<String, dynamic> toJson() => _$AuctionDataToJson(this);
}

@JsonSerializable()
class Product {

  Product({
    required this.auction, this.id,
    this.title,
    this.price,
    this.SKU,
    this.location,
    this.video_path,
    this.status,
    this.seller_phone,
    this.short_description,
    this.description,
    this.mileage,
    this.fuel_type,
    this.transmission,
    this.kilometers,
    this.is_distinct,
    this.type,
    this.category_id,
    this.user_id,
    this.created_at,
    this.updated_at,
    this.views_number,
    this.images,
    this.auction_bids,
    this.category,
    this.user,
  });

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);
  final int? id;
  final String? title;
  final int? price;
  final String? SKU;
  final Location? location;
  final String? video_path;
  final String? status;
  final String? seller_phone;
  final String? short_description;
  final String? description;
  final String? mileage;
  final String? fuel_type;
  final String? transmission;
  final String? kilometers;
  final int? is_distinct;
  final String? type;
  final int? category_id;
  final int? user_id;
  final String? created_at;
  final String? updated_at;
  final int? views_number;
  final Auction auction;
  final List<Image>? images;
  final List<AuctionBid>? auction_bids;
  final Category? category;
  final User? user;

  Map<String, dynamic> toJson() => _$ProductToJson(this);
}

@JsonSerializable()
class Location {

  Location({
    this.lat,
    this.long,
  });

  factory Location.fromJson(Map<String, dynamic> json) =>
      _$LocationFromJson(json);
  final String? lat;
  final String? long;

  Map<String, dynamic> toJson() => _$LocationToJson(this);
}

@JsonSerializable()
class Auction {

  Auction({
    this.id,
    this.product_id,
    this.winner_id,
    this.date,
    this.start_time,
    this.end_time,
    this.end_date,
    this.current_price,
    this.minimum_increase,
    this.auto_start_after_end,
    this.user_product_received,
    this.merchant_product_received,
    this.created_at,
    this.updated_at,
    this.winner,
  });

  factory Auction.fromJson(Map<String, dynamic> json) =>
      _$AuctionFromJson(json);
  final int? id;
  final int? product_id;
  final int? winner_id;
  final String? date;
  final String? start_time;
  final String? end_time;
  final String? end_date;
  final String? current_price;
  final int? minimum_increase;
  final int? auto_start_after_end;
  final int? user_product_received;
  final int? merchant_product_received;
  final String? created_at;
  final String? updated_at;
  final Winner? winner;

  Map<String, dynamic> toJson() => _$AuctionToJson(this);
}

@JsonSerializable()
class Image {

  Image({
    this.id,
    this.path,
    this.imageable_type,
    this.imageable_id,
  });

  factory Image.fromJson(Map<String, dynamic> json) => _$ImageFromJson(json);
  final int? id;
  final String? path;
  final String? imageable_type;
  final int? imageable_id;

  Map<String, dynamic> toJson() => _$ImageToJson(this);
}

@JsonSerializable()
class AuctionBid {

  AuctionBid({
    this.id,
    this.bids_amount,
    this.user_id,
    this.auction_id,
    this.created_at,
    this.updated_at,
    this.user,
  });

  factory AuctionBid.fromJson(Map<String, dynamic> json) =>
      _$AuctionBidFromJson(json);
  final int? id;

  /// The bid value. The API is inconsistent here: depending on the endpoint it
  /// is keyed `bids_amount`, `bid_amount`, or `amount`, and it may arrive as a
  /// JSON number rather than a string. Reading it strictly as
  /// `json['bids_amount'] as String?` therefore yielded `null` (rendered as
  /// "null ريال" in the bids list), so all the variants are accepted here.
  @JsonKey(readValue: _readBidsAmount, fromJson: _bidsAmountFromJson)
  final String? bids_amount;
  final int? user_id;
  final int? auction_id;
  final String? created_at;
  final String? updated_at;
  final User? user;

  Map<String, dynamic> toJson() => _$AuctionBidToJson(this);
}

Object? _readBidsAmount(Map<dynamic, dynamic> json, String key) =>
    json[key] ?? json['bid_amount'] ?? json['amount'];

String? _bidsAmountFromJson(Object? value) {
  if (value == null) return null;
  final text = value.toString().trim();
  return text.isEmpty ? null : text;
}

@JsonSerializable()
class Category {

  Category({
    this.id,
    this.name_ar,
    this.name_en,
  });

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);
  final int? id;
  final String? name_ar;
  final String? name_en;

  Map<String, dynamic> toJson() => _$CategoryToJson(this);
}

@JsonSerializable()
class User {

  User({
    this.id,
    this.first_name,
    this.last_name,
    this.phone,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  final int? id;
  final String? first_name;
  final String? last_name;
  final String? phone;

  Map<String, dynamic> toJson() => _$UserToJson(this);
}

@JsonSerializable()
class Winner {

  Winner({
    this.id,
    this.first_name,
    this.last_name,
  });

  factory Winner.fromJson(Map<String, dynamic> json) => _$WinnerFromJson(json);
  final int? id;
  final String? first_name;
  final String? last_name;

  Map<String, dynamic> toJson() => _$WinnerToJson(this);
}

@JsonSerializable()
class Link {

  Link({
    this.url,
    this.label,
    this.active,
  });

  factory Link.fromJson(Map<String, dynamic> json) => _$LinkFromJson(json);
  final String? url;
  final String? label;
  final bool? active;

  Map<String, dynamic> toJson() => _$LinkToJson(this);
}

// Helper function to safely convert JSON value to int?
int? _intFromJson(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is num) return value.toInt();
  return null;
}
