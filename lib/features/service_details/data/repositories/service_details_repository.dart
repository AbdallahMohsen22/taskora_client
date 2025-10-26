import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/service_details/data/models/services_details_response_model.dart';
import 'package:taskora/features/service_details/data/models/additional_services_response_model.dart';

class ServiceDetailsRepository {
  final ApiClient _apiClient = di<ApiClient>();

  Future<ServicesDetailsResponseModel> getServiceDetails(int serviceId) async {
    return _apiClient.getServicesDetails(serviceId);
  }

  Future<AdditionalServicesResponseModel> getAdditionalServices(
    int serviceId,
    int nearestBranchId,
  ) async {
    return _apiClient.getAdditionalServices(serviceId, nearestBranchId);
  }
}
