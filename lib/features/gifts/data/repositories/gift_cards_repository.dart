import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/gifts/data/models/get_all_gift_cards_response_model.dart';

class GiftCardsRepository {
  final ApiClient _apiClient = di<ApiClient>();

  Future<GetAllGiftCardsResponseModel> getGiftCards() {
    return _apiClient.getGiftCards();
  }
}
