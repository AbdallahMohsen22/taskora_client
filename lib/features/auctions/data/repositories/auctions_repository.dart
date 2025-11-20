import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/ads/data/models/increment_views_number_response_model.dart';
import 'package:taskora/features/auctions/data/models/get_all_auctions_response_model.dart';
import 'package:taskora/features/auctions/data/models/one_auction_details_response_model.dart';

class AuctionsRepository {
  const AuctionsRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<GetAllAuctionsResponseModel> getAllAuctions() async {
    return _apiClient.getAllAuctions();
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
}
