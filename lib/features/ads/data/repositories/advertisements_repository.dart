import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/ads/data/create_advertisement_request_model.dart';
import 'package:taskora/features/ads/data/create_advertisement_response_model.dart';
import 'package:taskora/features/ads/data/models/get_all_advertisement_response_model.dart';
import 'package:taskora/features/ads/data/models/increment_views_number_response_model.dart';
import 'package:taskora/features/ads/data/models/one_advertisement_details_response_model.dart';

class AdvertisementsRepository {
  const AdvertisementsRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<CreateAdvertisementResponseModel> createAdvertisement(
    CreateAdvertisementRequestModel request,
  ) async {
    // Call the API client method - Retrofit will handle File to MultipartFile conversion
    return _apiClient.createAdvertisements(
      request.categoryId,
      request.title,
      request.price,
      request.shortDescription,
      request.description,
      request.locationLat.toString(),
      request.locationLong.toString(),
      request.isDistinct,
      request.images,
      // request.videoPath,
    );
  }

  Future<GetAllAdvertisementResponseModel> getAllAdvertisements({
    int? minPrice,
    int? maxPrice,
    int? categoryId,
    int? page,
  }) async {
    return _apiClient.getAllAdvertisements(
      minPrice: minPrice,
      maxPrice: maxPrice,
      categoryId: categoryId,
      page: page,
    );
  }

  Future<OneAdvertisementDetailsResponseModel> getOneAdvertisement(
    int advertisementId,
  ) async {
    return _apiClient.getOneAdvertisement(advertisementId);
  }

  Future<IncrementViewsNumberResponseModel> incrementViewsNumber(
    int productId,
  ) {
    return _apiClient.incrementViewsNumber(productId);
  }
}
