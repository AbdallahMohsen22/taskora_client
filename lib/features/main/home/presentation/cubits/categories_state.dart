import 'package:taskora/features/main/home/data/models/categories_response_model.dart';
import 'package:taskora/features/main/home/data/models/services_by_category_response_model.dart';
import 'package:taskora/features/services/data/models/get_service_types_response_model.dart';

abstract class CategoriesState {
  const CategoriesState();
}

class CategoriesInitial extends CategoriesState {
  const CategoriesInitial();
}

class CategoriesLoading extends CategoriesState {
  const CategoriesLoading();
}

class CategoriesLoaded extends CategoriesState {

  const CategoriesLoaded({
    required this.categories,
    this.searchQuery,
  });
  final List<CategoryItem> categories;
  final String? searchQuery;
}

class CategoriesError extends CategoriesState {

  const CategoriesError(this.message);
  final String message;
}

class ServicesByCategoryLoading extends CategoriesState {
  const ServicesByCategoryLoading();
}

class ServicesByCategoryLoaded extends CategoriesState {

  const ServicesByCategoryLoaded({
    required this.services,
    required this.categoryId,
  });
  final List<ServiceItemModel> services;
  final int categoryId;
}

class ServicesByCategoryError extends CategoriesState {

  const ServicesByCategoryError(this.message, this.categoryId);
  final String message;
  final int categoryId;
}

class ServiceTypesLoading extends CategoriesState {
  const ServiceTypesLoading();
}

class ServiceTypesLoaded extends CategoriesState {
  const ServiceTypesLoaded({
    required this.serviceTypes,
    required this.categoryId,
  });
  final List<ServiceTypeItem> serviceTypes;
  final int categoryId;
}

class ServiceTypesError extends CategoriesState {
  const ServiceTypesError(this.message, this.categoryId);
  final String message;
  final int categoryId;
}

