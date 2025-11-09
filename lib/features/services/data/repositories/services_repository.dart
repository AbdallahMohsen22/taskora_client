import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/services/data/models/get_all_services_response_model.dart';

class ServicesRepository {
  const ServicesRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<GetAllServicesResponseModel> getAllServices() async {
    return await _apiClient.getAllServices();
  }
}

