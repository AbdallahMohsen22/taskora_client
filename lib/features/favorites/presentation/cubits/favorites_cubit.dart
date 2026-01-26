import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:taskora/features/ads/data/models/get_all_advertisement_response_model.dart';
import 'package:taskora/features/auctions/data/models/get_all_auctions_response_model.dart';
import 'package:taskora/features/favorites/data/favorites_cache_service.dart';
import 'package:taskora/features/favorites/presentation/cubits/favorites_state.dart';

@lazySingleton
class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit() : super(const FavoritesState.initial());

  Future<void> loadFavorites() async {
    emit(const FavoritesState.loading());
    try {
      final ads = await FavoritesCacheService.getFavoriteAds();
      final auctions = await FavoritesCacheService.getFavoriteAuctions();
      emit(
        FavoritesState.success(favoriteAds: ads, favoriteAuctions: auctions),
      );
    } catch (e) {
      emit(FavoritesState.error(message: e.toString()));
    }
  }

  Future<void> toggleAdFavorite(Advertisement ad) async {
    state.maybeWhen(
      success: (favoriteAds, favoriteAuctions) async {
        final List<Advertisement> updatedAds = List.from(favoriteAds);
        final isFavorite = updatedAds.any((item) => item.id == ad.id);

        if (isFavorite) {
          updatedAds.removeWhere((item) => item.id == ad.id);
        } else {
          updatedAds.add(ad);
        }

        await FavoritesCacheService.saveFavoriteAds(updatedAds);
        emit(
          FavoritesState.success(
            favoriteAds: updatedAds,
            favoriteAuctions: favoriteAuctions,
          ),
        );
      },
      orElse: () {},
    );
  }

  Future<void> toggleAuctionFavorite(Product auction) async {
    state.maybeWhen(
      success: (favoriteAds, favoriteAuctions) async {
        final List<Product> updatedAuctions = List.from(favoriteAuctions);
        final isFavorite = updatedAuctions.any((item) => item.id == auction.id);

        if (isFavorite) {
          updatedAuctions.removeWhere((item) => item.id == auction.id);
        } else {
          updatedAuctions.add(auction);
        }

        await FavoritesCacheService.saveFavoriteAuctions(updatedAuctions);
        emit(
          FavoritesState.success(
            favoriteAds: favoriteAds,
            favoriteAuctions: updatedAuctions,
          ),
        );
      },
      orElse: () {},
    );
  }

  bool isAdFavorite(int? id) {
    if (id == null) return false;
    return state.maybeWhen(
      success: (ads, _) => ads.any((ad) => ad.id == id),
      orElse: () => false,
    );
  }

  bool isAuctionFavorite(int? id) {
    if (id == null) return false;
    return state.maybeWhen(
      success: (_, auctions) => auctions.any((a) => a.id == id),
      orElse: () => false,
    );
  }
}
