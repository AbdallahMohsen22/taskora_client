import 'dart:convert';
import 'package:hive/hive.dart';
import 'package:taskora/core/constants/cache_constants.dart';
import 'package:taskora/features/ads/data/models/get_all_advertisement_response_model.dart';
import 'package:taskora/features/auctions/data/models/get_all_auctions_response_model.dart';

class FavoritesCacheService {
  static const String _boxName = CacheConstants.favoritesBoxName;
  static const String _adsKey = "favoriteAds";
  static const String _auctionsKey = "favoriteAuctions";

  static Future<void> saveFavoriteAds(List<Advertisement> ads) async {
    final box = await Hive.openBox(_boxName);
    final List<String> adsJson = ads
        .map((ad) => jsonEncode(ad.toJson()))
        .toList();
    await box.put(_adsKey, adsJson);
  }

  static Future<List<Advertisement>> getFavoriteAds() async {
    final box = await Hive.openBox(_boxName);
    final List<dynamic>? adsJson = box.get(_adsKey);
    if (adsJson == null) return [];
    return adsJson
        .map((ad) => Advertisement.fromJson(jsonDecode(ad as String)))
        .toList();
  }

  static Future<void> saveFavoriteAuctions(List<Product> auctions) async {
    final box = await Hive.openBox(_boxName);
    final List<String> auctionsJson = auctions
        .map((auction) => jsonEncode(auction.toJson()))
        .toList();
    await box.put(_auctionsKey, auctionsJson);
  }

  static Future<List<Product>> getFavoriteAuctions() async {
    final box = await Hive.openBox(_boxName);
    final List<dynamic>? auctionsJson = box.get(_auctionsKey);
    if (auctionsJson == null) return [];
    return auctionsJson
        .map((auction) => Product.fromJson(jsonDecode(auction as String)))
        .toList();
  }

  static Future<void> clearAll() async {
    final box = await Hive.openBox(_boxName);
    await box.clear();
  }
}
