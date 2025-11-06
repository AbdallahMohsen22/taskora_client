import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/ads/data/create_advertisement_request_model.dart';
import 'package:taskora/features/ads/data/create_advertisement_response_model.dart';

class AdvertisementsRepository {
  const AdvertisementsRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<CreateAdvertisementResponseModel> createAdvertisement(
    CreateAdvertisementRequestModel request,
  ) async {
    // Call the API client method - Retrofit will handle File to MultipartFile conversion
    return await _apiClient.createAdvertisements(
      request.categoryId,
      request.title,
      request.price,
      request.shortDescription,
      request.description,
      request.locationLat.toString(),
      request.locationLong.toString(),
      request.isDistinct,
      request.images,
      request.videoPath,
    );
  }
}
