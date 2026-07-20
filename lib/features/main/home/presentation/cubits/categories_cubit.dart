import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/features/main/home/data/models/categories_response_model.dart';
import 'package:taskora/features/main/home/data/repositories/categories_repository.dart';
import 'package:taskora/features/main/home/presentation/cubits/categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit() : super(const CategoriesInitial());

  static CategoriesCubit get(BuildContext context) =>
      BlocProvider.of<CategoriesCubit>(context);

  final CategoriesRepository _categoriesRepository = di<CategoriesRepository>();

  List<CategoryItem> _allCategories = [];
  List<CategoryItem> _filteredCategories = [];

  List<CategoryItem> get allCategories => _allCategories;
  List<CategoryItem> get filteredCategories => _filteredCategories;

  Future<void> getCategories({String? categoryType}) async {
    emit(const CategoriesLoading());

    try {
      final categories = <CategoryItem>[];
      var page = 1;

      // The endpoint paginates its results, so keep requesting pages
      // until the API reports there are no more left.
      while (true) {
        final response = await _categoriesRepository.getCategories(
          categoryType: categoryType,
          page: page,
        );

        if (!(response.success ?? false) || response.data?.data == null) {
          emit(
            CategoriesError(response.message ?? 'Failed to load categories'),
          );
          return;
        }

        categories.addAll(response.data!.data!);

        final currentPage = response.data!.currentPage ?? page;
        final lastPage = response.data!.lastPage ?? currentPage;
        if (currentPage >= lastPage) break;
        page = currentPage + 1;
      }

      _allCategories = categories;
      _filteredCategories = _allCategories;
      emit(CategoriesLoaded(categories: _filteredCategories));
    } on DioException catch (e) {
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      emit(CategoriesError(errorMessage));
    } catch (e) {
      emit(CategoriesError(e.toString()));
    }
  }

  Future<void> searchCategories(String query) async {
    if (query.isEmpty) {
      _filteredCategories = _allCategories;
      emit(CategoriesLoaded(categories: _filteredCategories));
      return;
    }

    emit(const CategoriesLoading());

    try {
      final response = await _categoriesRepository.searchCategories(query);

      if (response.success ?? false && response.data?.data != null) {
        _filteredCategories = response.data!.data!;
        emit(
          CategoriesLoaded(
            categories: _filteredCategories,
            searchQuery: query,
          ),
        );
      } else {
        emit(
          CategoriesError(response.message ?? 'Failed to search categories'),
        );
      }
    } on DioException catch (e) {
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      emit(CategoriesError(errorMessage));
    } catch (e) {
      emit(CategoriesError(e.toString()));
    }
  }

  Future<void> getServicesByCategoryId(int categoryId) async {
    emit(const ServicesByCategoryLoading());

    try {
      final response = await _categoriesRepository.getServicesByCategoryId(
        categoryId,
      );

      if (response.success ?? false && response.data?.data != null) {
        emit(
          ServicesByCategoryLoaded(
            services: response.data!.data!,
            categoryId: categoryId,
          ),
        );
      } else {
        emit(
          ServicesByCategoryError(
            response.message ?? 'Failed to load services',
            categoryId,
          ),
        );
      }
    } on DioException catch (e) {
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      emit(ServicesByCategoryError(errorMessage, categoryId));
    } catch (e) {
      emit(ServicesByCategoryError(e.toString(), categoryId));
    }
  }

  Future<void> getServiceTypes(int categoryId) async {
    emit(const ServiceTypesLoading());

    try {
      final response = await _categoriesRepository.getServiceTypes(categoryId);

      if (response.success ?? false) {
        emit(
          ServiceTypesLoaded(
            serviceTypes: response.data ?? [],
            categoryId: categoryId,
          ),
        );
      } else {
        emit(
          ServiceTypesError(
            response.message ?? 'Failed to load service types',
            categoryId,
          ),
        );
      }
    } on DioException catch (e) {
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      emit(ServiceTypesError(errorMessage, categoryId));
    } catch (e) {
      emit(ServiceTypesError(e.toString(), categoryId));
    }
  }

  void clearSearch() {
    _filteredCategories = _allCategories;
    emit(CategoriesLoaded(categories: _filteredCategories));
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
