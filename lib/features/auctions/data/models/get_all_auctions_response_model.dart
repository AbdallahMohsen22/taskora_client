import 'package:json_annotation/json_annotation.dart';

part 'get_all_auctions_response_model.g.dart';

@JsonSerializable()
class GetAllAuctionsResponseModel {
  final bool success;
  final String message;
  final AuctionData data;

  GetAllAuctionsResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory GetAllAuctionsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllAuctionsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllAuctionsResponseModelToJson(this);
}

@JsonSerializable()
class AuctionData {
  final int current_page;
  final List<Product> data;
  final String first_page_url;
  final int from;
  final int last_page;
  final String last_page_url;
  final List<Link> links;
  final String? next_page_url;
  final String path;
  final int per_page;
  final String? prev_page_url;
  final int to;
  final int total;

  AuctionData({
    required this.current_page,
    required this.data,
    required this.first_page_url,
    required this.from,
    required this.last_page,
    required this.last_page_url,
    required this.links,
    this.next_page_url,
    required this.path,
    required this.per_page,
    this.prev_page_url,
    required this.to,
    required this.total,
  });

  factory AuctionData.fromJson(Map<String, dynamic> json) =>
      _$AuctionDataFromJson(json);

  Map<String, dynamic> toJson() => _$AuctionDataToJson(this);
}

@JsonSerializable()
class Product {
  final int id;
  final String title;
  final int price;
  final String SKU;
  final Location location;
  final String? video_path;
  final String status;
  final String? seller_phone;
  final String short_description;
  final String description;
  final int is_distinct;
  final String type;
  final int category_id;
  final int user_id;
  final String created_at;
  final String updated_at;
  final int views_number;
  final Auction auction;
  final List<Image> images;
  final List<AuctionBid> auction_bids;
  final Category category;
  final User user;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.SKU,
    required this.location,
    this.video_path,
    required this.status,
    this.seller_phone,
    required this.short_description,
    required this.description,
    required this.is_distinct,
    required this.type,
    required this.category_id,
    required this.user_id,
    required this.created_at,
    required this.updated_at,
    required this.views_number,
    required this.auction,
    required this.images,
    required this.auction_bids,
    required this.category,
    required this.user,
  });

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);

  Map<String, dynamic> toJson() => _$ProductToJson(this);
}

@JsonSerializable()
class Location {
  final String lat;
  final String long;

  Location({
    required this.lat,
    required this.long,
  });

  factory Location.fromJson(Map<String, dynamic> json) =>
      _$LocationFromJson(json);

  Map<String, dynamic> toJson() => _$LocationToJson(this);
}

@JsonSerializable()
class Auction {
  final int id;
  final int product_id;
  final int? winner_id;
  final String date;
  final String start_time;
  final String end_time;
  final String current_price;
  final int minimum_increase;
  final int auto_start_after_end;
  final int? user_product_received;
  final int? merchant_product_received;
  final String created_at;
  final String updated_at;
  final Winner? winner;

  Auction({
    required this.id,
    required this.product_id,
    this.winner_id,
    required this.date,
    required this.start_time,
    required this.end_time,
    required this.current_price,
    required this.minimum_increase,
    required this.auto_start_after_end,
    this.user_product_received,
    this.merchant_product_received,
    required this.created_at,
    required this.updated_at,
    this.winner,
  });

  factory Auction.fromJson(Map<String, dynamic> json) =>
      _$AuctionFromJson(json);

  Map<String, dynamic> toJson() => _$AuctionToJson(this);
}

@JsonSerializable()
class Image {
  final int id;
  final String path;
  final String imageable_type;
  final int imageable_id;

  Image({
    required this.id,
    required this.path,
    required this.imageable_type,
    required this.imageable_id,
  });

  factory Image.fromJson(Map<String, dynamic> json) => _$ImageFromJson(json);

  Map<String, dynamic> toJson() => _$ImageToJson(this);
}

@JsonSerializable()
class AuctionBid {
  final int id;
  final String bids_amount;
  final int user_id;
  final int auction_id;
  final String created_at;
  final String updated_at;
  final User user;

  AuctionBid({
    required this.id,
    required this.bids_amount,
    required this.user_id,
    required this.auction_id,
    required this.created_at,
    required this.updated_at,
    required this.user,
  });

  factory AuctionBid.fromJson(Map<String, dynamic> json) =>
      _$AuctionBidFromJson(json);

  Map<String, dynamic> toJson() => _$AuctionBidToJson(this);
}

@JsonSerializable()
class Category {
  final int id;
  final String name_ar;
  final String name_en;

  Category({
    required this.id,
    required this.name_ar,
    required this.name_en,
  });

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryToJson(this);
}

@JsonSerializable()
class User {
  final int id;
  final String first_name;
  final String last_name;
  final String? phone;

  User({
    required this.id,
    required this.first_name,
    required this.last_name,
    this.phone,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);
}

@JsonSerializable()
class Winner {
  final int id;
  final String first_name;
  final String last_name;

  Winner({
    required this.id,
    required this.first_name,
    required this.last_name,
  });

  factory Winner.fromJson(Map<String, dynamic> json) => _$WinnerFromJson(json);

  Map<String, dynamic> toJson() => _$WinnerToJson(this);
}

@JsonSerializable()
class Link {
  final String? url;
  final String label;
  final bool active;

  Link({
    this.url,
    required this.label,
    required this.active,
  });

  factory Link.fromJson(Map<String, dynamic> json) => _$LinkFromJson(json);

  Map<String, dynamic> toJson() => _$LinkToJson(this);
}