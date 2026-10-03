import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/ads/data/models/increment_views_number_response_model.dart';
import 'package:taskora/features/auctions/data/models/get_all_auctions_response_model.dart';
import 'package:taskora/features/auctions/data/models/one_auction_details_response_model.dart';
import 'package:taskora/features/auctions/data/models/place_bid_request_body.dart';
import 'package:taskora/features/auctions/data/models/place_bid_response_model.dart';
import 'package:taskora/features/auctions/data/models/get_bids_response_model.dart';

class AuctionsRepository {
  const AuctionsRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<GetAllAuctionsResponseModel> getAllAuctions({
    int? minPrice,
    int? maxPrice,
    int? categoryId,
    int? page,
  }) async {
    return _apiClient.getAllAuctions(
      minPrice: minPrice,
      maxPrice: maxPrice,
      categoryId: categoryId,
      page: page,
    );
  }

  Future<GetAllAuctionsResponseModel> getMyAuctions({int? page}) async {
    return _apiClient.getMyAuctions(page: page);
  }

  Future<OneAuctionDetailsResponseModel> getOneAuction(
    int auctionId,
  ) async {
    return _apiClient.getOneAuction(auctionId);
  }

  Future<IncrementViewsNumberResponseModel> incrementViewsNumber(
    int productId,
  ) {
    return _apiClient.incrementViewsNumber(productId);
  }

  Future<PlaceBidResponseModel> placeBid(
    int auctionId,
    PlaceBidRequestBody body,
  ) async {
    return _apiClient.placeBid(auctionId, body);
  }

  Future<PlaceBidResponseModel> buyNow(
    int auctionId,
  ) async {
    return _apiClient.buyNow(auctionId);
  }

  Future<PlaceBidResponseModel> sellNow(
    int auctionId,
  ) async {
    return _apiClient.sellNow(auctionId);
  }

  Future<GetBidsResponseModel> getAuctionBids(
    int auctionId,
  ) async {
    return _apiClient.getAuctionBids(auctionId);
  }
}
