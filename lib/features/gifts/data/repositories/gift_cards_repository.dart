import 'package:injectable/injectable.dart';
import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/gifts/data/models/get_all_gift_cards_response_model.dart';

@injectable
class GiftCardsRepository {
  const GiftCardsRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<GetAllGiftCardsResponseModel> getGiftCards() {
    return _apiClient.getGiftCards();
  }
}
