import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/features/ads/data/repositories/advertisements_repository.dart';
import 'package:taskora/features/ads/presentation/cubits/product_categories_state.dart';

class ProductCategoriesCubit extends Cubit<ProductCategoriesState> {
  ProductCategoriesCubit() : super(const ProductCategoriesInitial());

  static ProductCategoriesCubit get(BuildContext context) =>
      BlocProvider.of<ProductCategoriesCubit>(context);

  final AdvertisementsRepository _repository = di<AdvertisementsRepository>();

  Future<void> getProductCategories() async {
    emit(const ProductCategoriesLoading());

    try {
      final response = await _repository.getProductCategories();

      if (response.success ?? false && response.data != null) {
        emit(ProductCategoriesLoaded(categories: response.data!));
      } else {
        emit(
          ProductCategoriesError(
            response.message ?? 'Failed to load categories',
          ),
        );
      }
    } on DioException catch (e) {
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      emit(ProductCategoriesError(errorMessage));
    } catch (e) {
      emit(ProductCategoriesError(e.toString()));
    }
  }

  String _extractErrorMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      if (data.containsKey('message')) {
        return data['message'].toString();
      }
      if (data.containsKey('error')) {
        return data['error'].toString();
      }
    }
    return 'An error occurred';
  }
}
