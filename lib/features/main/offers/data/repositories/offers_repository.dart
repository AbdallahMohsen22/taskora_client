import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/main/offers/data/models/get_all_offers_response_model.dart';

class OffersRepository {
  final ApiClient _apiClient = di<ApiClient>();

  Future<GetAllOffersResponseModel> getAllOffers() async {
    return _apiClient.getAllOffers();
  }

}
