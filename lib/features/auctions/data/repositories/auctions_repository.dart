import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/auctions/data/models/get_all_auctions_response_model.dart';
import 'package:taskora/features/auctions/data/models/one_auction_details_response_model.dart';

class AuctionsRepository {
  const AuctionsRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<GetAllAuctionsResponseModel> getAllAuctions() async {
    return await _apiClient.getAllAuctions();
  }

  Future<OneAuctionDetailsResponseModel> getOneAuction(
    int auctionId,
  ) async {
    return await _apiClient.getOneAuction(auctionId);
  }
}
