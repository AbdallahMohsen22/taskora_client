import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:taskora/features/ads/data/models/get_all_advertisement_response_model.dart';
import 'package:taskora/features/auctions/data/models/get_all_auctions_response_model.dart';

part 'favorites_state.freezed.dart';

@freezed
sealed class FavoritesState with _$FavoritesState {
  const factory FavoritesState.initial() = _Initial;
  const factory FavoritesState.loading() = _Loading;
  const factory FavoritesState.success({
    required List<Advertisement> favoriteAds,
    required List<Product> favoriteAuctions,
  }) = _Success;
  const factory FavoritesState.error({required String message}) = _Error;
}
