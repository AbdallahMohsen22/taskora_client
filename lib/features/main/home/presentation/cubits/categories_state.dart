import 'package:taskora/features/main/home/data/models/categories_response_model.dart';
import 'package:taskora/features/main/home/data/models/services_by_category_response_model.dart';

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
  final List<CategoryItem> categories;
  final String? searchQuery;

  const CategoriesLoaded({
    required this.categories,
    this.searchQuery,
  });
}

class CategoriesError extends CategoriesState {
  final String message;

  const CategoriesError(this.message);
}

class ServicesByCategoryLoading extends CategoriesState {
  const ServicesByCategoryLoading();
}

class ServicesByCategoryLoaded extends CategoriesState {
  final List<ServiceItemModel> services;
  final int categoryId;

  const ServicesByCategoryLoaded({
    required this.services,
    required this.categoryId,
  });
}

class ServicesByCategoryError extends CategoriesState {
  final String message;
  final int categoryId;

  const ServicesByCategoryError(this.message, this.categoryId);
}
