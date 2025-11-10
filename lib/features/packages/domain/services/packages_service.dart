import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/packages/data/models/get_all_packages_response_model.dart';
import 'package:taskora/features/packages/data/models/subscripe_packages_request_body.dart';
import 'package:taskora/features/packages/data/models/subscripe_packages_response_model.dart';
import 'package:taskora/features/packages/data/repositories/packages_repository.dart';

class PackagesService {
  final PackagesRepository _packagesRepository = di<PackagesRepository>();

  /// Gets all packages from the API
  /// Returns null if failed, otherwise returns the packages data
  Future<PackagesData?> getAllPackages() async {
    try {
      final response = await _packagesRepository.getAllPackages();

      if (response.success ?? false && response.data != null) {
        logI(
          'Successfully fetched ${response.data!.data?.length ?? 0} packages',
        );
        return response.data;
      } else {
        logW('Failed to get packages: ${response.message}');
        return null;
      }
    } catch (e) {
      logE('Error fetching packages: $e');
      return null;
    }
  }

  /// Gets packages list from the API
  /// Returns empty list if failed, otherwise returns the packages list
  Future<List<PackageItem>> getPackagesList() async {
    try {
      final packagesData = await getAllPackages();
      return packagesData?.data ?? [];
    } catch (e) {
      logE('Error getting packages list: $e');
      return [];
    }
  }

  /// Subscribe to a package
  /// Returns the subscription response with payment URL
  Future<SubscripePackagesResponseModel> subscribeToPackage(
    SubscripePackagesRequestBody requestBody,
  ) async {
    try {
      final response = await _packagesRepository.subscribeToPackage(
        requestBody,
      );
      logI('Package subscription request sent successfully');
      return response;
    } catch (e) {
      logE('Error subscribing to package: $e');
      rethrow;
    }
  }
}
