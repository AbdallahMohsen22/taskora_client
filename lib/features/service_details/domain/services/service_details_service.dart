import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/service_details/data/models/additional_services_response_model.dart';
import 'package:taskora/features/service_details/data/models/services_details_response_model.dart';
import 'package:taskora/features/service_details/data/repositories/service_details_repository.dart';

class ServiceDetailsService {
  final ServiceDetailsRepository _serviceDetailsRepository =
      di<ServiceDetailsRepository>();

  /// Gets service details from the API
  /// Returns null if failed, otherwise returns the service details data
  Future<ServiceDetails?> getServiceDetails(int serviceId) async {
    try {
      final response = await _serviceDetailsRepository.getServiceDetails(
        serviceId,
      );

      if (response.success ?? false && response.data?.serviceDetails != null) {
        logI('Successfully fetched service details for service ID: $serviceId');
        return response.data!.serviceDetails;
      } else {
        logW('Failed to get service details: ${response.message}');
        return null;
      }
    } catch (e) {
      logE('Error fetching service details: $e');
      return null;
    }
  }

  /// Gets additional services from the API
  /// Returns null if failed, otherwise returns the additional services data
  Future<List<AdditionalService>?> getAdditionalServices(
    int serviceId,
    int nearestBranchId,
  ) async {
    try {
      final response = await _serviceDetailsRepository.getAdditionalServices(
        serviceId,
        nearestBranchId,
      );

      if (response.success == true && response.data.data.isNotEmpty) {
        logI(
          'Successfully fetched ${response.data.data.length} additional services for service ID: $serviceId',
        );
        return response.data.data;
      } else {
        logW('No additional services found for service ID: $serviceId');
        return [];
      }
    } catch (e) {
      logE('Error fetching additional services: $e');
      return null;
    }
  }
}
