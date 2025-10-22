import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/packages/data/models/get_all_packages_response_model.dart';

class PackagesRepository {
  final ApiClient _apiClient = di<ApiClient>();

  Future<GetAllPackagesResponseModel> getAllPackages() async {
    return _apiClient.getPackages();
  }
}
