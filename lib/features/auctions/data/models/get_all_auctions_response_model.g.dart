// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_auctions_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllAuctionsResponseModel _$GetAllAuctionsResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetAllAuctionsResponseModel(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : AuctionData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetAllAuctionsResponseModelToJson(
        GetAllAuctionsResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data,
    };

AuctionData _$AuctionDataFromJson(Map<String, dynamic> json) => AuctionData(
      current_page: _intFromJson(json['current_page']),
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => Product.fromJson(e as Map<String, dynamic>))
          .toList(),
      first_page_url: json['first_page_url'] as String?,
      from: _intFromJson(json['from']),
      last_page: _intFromJson(json['last_page']),
      last_page_url: json['last_page_url'] as String?,
      links: (json['links'] as List<dynamic>?)
          ?.map((e) => Link.fromJson(e as Map<String, dynamic>))
          .toList(),
      next_page_url: json['next_page_url'] as String?,
      path: json['path'] as String?,
      per_page: _intFromJson(json['per_page']),
      prev_page_url: json['prev_page_url'] as String?,
      to: _intFromJson(json['to']),
      total: _intFromJson(json['total']),
    );

Map<String, dynamic> _$AuctionDataToJson(AuctionData instance) =>
    <String, dynamic>{
      'current_page': instance.current_page,
      'data': instance.data,
      'first_page_url': instance.first_page_url,
      'from': instance.from,
      'last_page': instance.last_page,
      'last_page_url': instance.last_page_url,
      'links': instance.links,
      'next_page_url': instance.next_page_url,
      'path': instance.path,
      'per_page': instance.per_page,
      'prev_page_url': instance.prev_page_url,
      'to': instance.to,
      'total': instance.total,
    };

Product _$ProductFromJson(Map<String, dynamic> json) => Product(
      auction: Auction.fromJson(json['auction'] as Map<String, dynamic>),
      id: (json['id'] as num?)?.toInt(),
      title: json['title'] as String?,
      price: (json['price'] as num?)?.toInt(),
      SKU: json['SKU'] as String?,
      location: json['location'] == null
          ? null
          : Location.fromJson(json['location'] as Map<String, dynamic>),
      video_path: json['video_path'] as String?,
      status: json['status'] as String?,
      seller_phone: json['seller_phone'] as String?,
      short_description: json['short_description'] as String?,
      description: json['description'] as String?,
      is_distinct: (json['is_distinct'] as num?)?.toInt(),
      type: json['type'] as String?,
      category_id: (json['category_id'] as num?)?.toInt(),
      user_id: (json['user_id'] as num?)?.toInt(),
      created_at: json['created_at'] as String?,
      updated_at: json['updated_at'] as String?,
      views_number: (json['views_number'] as num?)?.toInt(),
      images: (json['images'] as List<dynamic>?)
          ?.map((e) => Image.fromJson(e as Map<String, dynamic>))
          .toList(),
      auction_bids: (json['auction_bids'] as List<dynamic>?)
          ?.map((e) => AuctionBid.fromJson(e as Map<String, dynamic>))
          .toList(),
      category: json['category'] == null
          ? null
          : Category.fromJson(json['category'] as Map<String, dynamic>),
      user: json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ProductToJson(Product instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'price': instance.price,
      'SKU': instance.SKU,
      'location': instance.location,
      'video_path': instance.video_path,
      'status': instance.status,
      'seller_phone': instance.seller_phone,
      'short_description': instance.short_description,
      'description': instance.description,
      'is_distinct': instance.is_distinct,
      'type': instance.type,
      'category_id': instance.category_id,
      'user_id': instance.user_id,
      'created_at': instance.created_at,
      'updated_at': instance.updated_at,
      'views_number': instance.views_number,
      'auction': instance.auction,
      'images': instance.images,
      'auction_bids': instance.auction_bids,
      'category': instance.category,
      'user': instance.user,
    };

Location _$LocationFromJson(Map<String, dynamic> json) => Location(
      lat: json['lat'] as String?,
      long: json['long'] as String?,
    );

Map<String, dynamic> _$LocationToJson(Location instance) => <String, dynamic>{
      'lat': instance.lat,
      'long': instance.long,
    };

Auction _$AuctionFromJson(Map<String, dynamic> json) => Auction(
      id: (json['id'] as num?)?.toInt(),
      product_id: (json['product_id'] as num?)?.toInt(),
      winner_id: (json['winner_id'] as num?)?.toInt(),
      date: json['date'] as String?,
      start_time: json['start_time'] as String?,
      end_time: json['end_time'] as String?,
      end_date: json['end_date'] as String?,
      current_price: json['current_price'] as String?,
      minimum_increase: (json['minimum_increase'] as num?)?.toInt(),
      auto_start_after_end: (json['auto_start_after_end'] as num?)?.toInt(),
      user_product_received: (json['user_product_received'] as num?)?.toInt(),
      merchant_product_received:
          (json['merchant_product_received'] as num?)?.toInt(),
      created_at: json['created_at'] as String?,
      updated_at: json['updated_at'] as String?,
      winner: json['winner'] == null
          ? null
          : Winner.fromJson(json['winner'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AuctionToJson(Auction instance) => <String, dynamic>{
      'id': instance.id,
      'product_id': instance.product_id,
      'winner_id': instance.winner_id,
      'date': instance.date,
      'start_time': instance.start_time,
      'end_time': instance.end_time,
      'end_date': instance.end_date,
      'current_price': instance.current_price,
      'minimum_increase': instance.minimum_increase,
      'auto_start_after_end': instance.auto_start_after_end,
      'user_product_received': instance.user_product_received,
      'merchant_product_received': instance.merchant_product_received,
      'created_at': instance.created_at,
      'updated_at': instance.updated_at,
      'winner': instance.winner,
    };

Image _$ImageFromJson(Map<String, dynamic> json) => Image(
      id: (json['id'] as num?)?.toInt(),
      path: json['path'] as String?,
      imageable_type: json['imageable_type'] as String?,
      imageable_id: (json['imageable_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ImageToJson(Image instance) => <String, dynamic>{
      'id': instance.id,
      'path': instance.path,
      'imageable_type': instance.imageable_type,
      'imageable_id': instance.imageable_id,
    };

AuctionBid _$AuctionBidFromJson(Map<String, dynamic> json) => AuctionBid(
      id: (json['id'] as num?)?.toInt(),
      bids_amount: json['bids_amount'] as String?,
      user_id: (json['user_id'] as num?)?.toInt(),
      auction_id: (json['auction_id'] as num?)?.toInt(),
      created_at: json['created_at'] as String?,
      updated_at: json['updated_at'] as String?,
      user: json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AuctionBidToJson(AuctionBid instance) =>
    <String, dynamic>{
      'id': instance.id,
      'bids_amount': instance.bids_amount,
      'user_id': instance.user_id,
      'auction_id': instance.auction_id,
      'created_at': instance.created_at,
      'updated_at': instance.updated_at,
      'user': instance.user,
    };

Category _$CategoryFromJson(Map<String, dynamic> json) => Category(
      id: (json['id'] as num?)?.toInt(),
      name_ar: json['name_ar'] as String?,
      name_en: json['name_en'] as String?,
    );

Map<String, dynamic> _$CategoryToJson(Category instance) => <String, dynamic>{
      'id': instance.id,
      'name_ar': instance.name_ar,
      'name_en': instance.name_en,
    };

User _$UserFromJson(Map<String, dynamic> json) => User(
      id: (json['id'] as num?)?.toInt(),
      first_name: json['first_name'] as String?,
      last_name: json['last_name'] as String?,
      phone: json['phone'] as String?,
    );

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'id': instance.id,
      'first_name': instance.first_name,
      'last_name': instance.last_name,
      'phone': instance.phone,
    };

Winner _$WinnerFromJson(Map<String, dynamic> json) => Winner(
      id: (json['id'] as num?)?.toInt(),
      first_name: json['first_name'] as String?,
      last_name: json['last_name'] as String?,
    );

Map<String, dynamic> _$WinnerToJson(Winner instance) => <String, dynamic>{
      'id': instance.id,
      'first_name': instance.first_name,
      'last_name': instance.last_name,
    };

Link _$LinkFromJson(Map<String, dynamic> json) => Link(
      url: json['url'] as String?,
      label: json['label'] as String?,
      active: json['active'] as bool?,
    );

Map<String, dynamic> _$LinkToJson(Link instance) => <String, dynamic>{
      'url': instance.url,
      'label': instance.label,
      'active': instance.active,
    };
