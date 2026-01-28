import 'package:taskora/features/main/home/data/models/categories_response_model.dart';

abstract class ProductCategoriesState {
  const ProductCategoriesState();
}

class ProductCategoriesInitial extends ProductCategoriesState {
  const ProductCategoriesInitial();
}

class ProductCategoriesLoading extends ProductCategoriesState {
  const ProductCategoriesLoading();
}

class ProductCategoriesLoaded extends ProductCategoriesState {
  const ProductCategoriesLoaded({required this.categories});
  final List<CategoryItem> categories;
}

class ProductCategoriesError extends ProductCategoriesState {
  const ProductCategoriesError(this.message);
  final String message;
}
