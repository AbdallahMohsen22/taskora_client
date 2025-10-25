import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/gifts/data/models/send_gifts_request_model.dart';
import 'package:taskora/features/gifts/data/models/send_gifts_response_model.dart';

class SendGiftRepository {
  final ApiClient _apiClient = di<ApiClient>();

  Future<SendGiftsResponseModel> sendGift(SendGiftsRequestModel request) {
    return _apiClient.sendGift(request);
  }
}

