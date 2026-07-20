import 'package:injectable/injectable.dart';
import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/main/home/data/models/categories_response_model.dart';
import 'package:taskora/features/main/home/data/models/services_by_category_response_model.dart';
import 'package:taskora/features/services/data/models/get_service_types_response_model.dart';

@injectable
class CategoriesRepository {
  const CategoriesRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<CategoriesResponseModel> getCategories({
    String? categoryType,
    int? page,
  }) {
    return _apiClient.getCategories(categoryType: categoryType, page: page);
  }

  Future<CategoriesResponseModel> searchCategories(String query) {
    return _apiClient.searchCategories(query);
  }

  Future<ServicesByCategoryResponseModel> getServicesByCategoryId(
    int categoryId,
  ) {
    return _apiClient.getServicesByCategoryId(categoryId);
  }

  Future<GetServiceTypesResponseModel> getServiceTypes(int categoryId) {
    return _apiClient.getServiceTypes(categoryId);
  }
}
