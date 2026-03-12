import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/features/main/home/data/models/categories_response_model.dart';
import 'package:taskora/features/main/home/data/models/services_by_category_response_model.dart' as services_model;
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

  Future<void> getCategories() async {
    emit(const CategoriesLoading());

    try {
      final response = await _categoriesRepository.getCategories();

      if (response.success ?? false && response.data?.data != null) {
        _allCategories = response.data!.data!;
        _filteredCategories = _allCategories;
        emit(CategoriesLoaded(categories: _filteredCategories));
      } else {
        _emitDummyCategories();
        logW('Failed to load categories: ${response.message}, showing dummy data');
      }
    } on DioException catch (e) {
      _emitDummyCategories();
      logE('DioError loading categories: $e, showing dummy data');
    } catch (e) {
      _emitDummyCategories();
      logE('Error loading categories: $e, showing dummy data');
    }
  }

  void _emitDummyCategories() {
    _allCategories = [
      CategoryItem(
        id: 1,
        nameAr: "سباكة",
        nameEn: "Plumbing",
        image: "https://images.unsplash.com/photo-1504148455328-c376907d081c?q=80&w=600",
        status: 1,
      ),
      CategoryItem(
        id: 2,
        nameAr: "كهرباء",
        nameEn: "Electricity",
        image: "https://images.unsplash.com/photo-1621905251189-08b45d6a269e?q=80&w=600",
        status: 1,
      ),
      CategoryItem(
        id: 3,
        nameAr: "تكييف",
        nameEn: "Air Conditioning",
        image: "https://images.unsplash.com/photo-1631541486333-809cc2698941?q=80&w=600",
        status: 1,
      ),
      CategoryItem(
        id: 4,
        nameAr: "نظافة",
        nameEn: "Cleaning",
        image: "https://images.unsplash.com/photo-1581578731548-cff4694f587d?q=80&w=600",
        status: 1,
      ),
    ];
    _filteredCategories = _allCategories;
    emit(CategoriesLoaded(categories: _filteredCategories));
  }

  void logW(String message) {
    // Helper to log warning if logger is not globally available in this file scope
    debugPrint('WARNING: $message');
  }

  void logE(String message) {
    // Helper to log error
    debugPrint('ERROR: $message');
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
        _emitDummyServices(categoryId);
        logW('Failed to load services: ${response.message}, showing dummy data');
      }
    } on DioException catch (e) {
      _emitDummyServices(categoryId);
      logE('DioError loading services: $e, showing dummy data');
    } catch (e) {
      _emitDummyServices(categoryId);
      logE('Error loading services: $e, showing dummy data');
    }
  }

  void _emitDummyServices(int categoryId) {
    final List<services_model.ServiceItemModel> dummyServices = [
      services_model.ServiceItemModel(
        id: 1,
        nameAr: "خدمة صيانة فورية",
        nameEn: "Instant Maintenance",
        price: "100",
        categoryId: categoryId,
      ),
      services_model.ServiceItemModel(
        id: 2,
        nameAr: "فحص شامل",
        nameEn: "Full Inspection",
        price: "200",
        categoryId: categoryId,
      ),
    ];
    emit(
      ServicesByCategoryLoaded(
        services: dummyServices,
        categoryId: categoryId,
      ),
    );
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
