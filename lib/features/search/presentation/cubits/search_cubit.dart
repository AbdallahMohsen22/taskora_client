import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/search/presentation/cubits/search_state.dart';
import 'package:taskora/features/services/data/models/get_all_services_response_model.dart';
import 'package:taskora/features/services/data/repositories/services_repository.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(const SearchState.initial());

  static SearchCubit get(BuildContext context) =>
      BlocProvider.of<SearchCubit>(context);

  final ServicesRepository _servicesRepository = di<ServicesRepository>();
  List<ServiceItem> _allServices = [];
  String _pendingSearchQuery = '';

  Future<void> loadServices() async {
    emit(const SearchState.loading());

    try {
      final response = await _servicesRepository.getAllServices();

      if ((response.success ?? false) && response.data != null) {
        final servicesData = response.data!;
        _allServices = servicesData.data ?? [];

        if (_allServices.isNotEmpty) {
          // If there's a pending search query, search now
          if (_pendingSearchQuery.isNotEmpty) {
            searchServices(_pendingSearchQuery);
            _pendingSearchQuery = '';
          } else {
            emit(SearchState.success(services: _allServices));
          }
          logI('Loaded ${_allServices.length} services successfully');
        } else {
          emit(const SearchState.empty());
          logW('No services found');
        }
      } else {
        emit(
          SearchState.error(
            message: response.message ?? 'Failed to load services',
          ),
        );
        logE('Failed to load services: ${response.message}');
      }
    } on Exception catch (e) {
      emit(SearchState.error(message: e.toString()));
      logE('Error loading services: $e');
    }
  }

  void searchServices(String query) {
    // Store the query if services haven't loaded yet
    if (_allServices.isEmpty) {
      _pendingSearchQuery = query;
      logW('Services not loaded yet, storing query: "$query"');
      return;
    }

    if (query.isEmpty) {
      _pendingSearchQuery = '';
      if (_allServices.isNotEmpty) {
        emit(SearchState.success(services: _allServices));
      } else {
        emit(const SearchState.initial());
      }
      return;
    }

    final searchQuery = query.toLowerCase().trim();
    logI('Searching for: "$searchQuery" in ${_allServices.length} services');

    final filteredServices = _allServices.where((service) {
      // Search by nameAr
      final nameAr = service.nameAr?.toLowerCase() ?? '';
      if (nameAr.contains(searchQuery)) return true;

      // Search by nameEn
      final nameEn = service.nameEn?.toLowerCase() ?? '';
      if (nameEn.contains(searchQuery)) return true;

      // Search by price
      final price = service.price?.toLowerCase() ?? '';
      if (price.contains(searchQuery)) return true;

      return false;
    }).toList();

    logI(
      'Filtered ${filteredServices.length} services from ${_allServices.length} total',
    );

    if (filteredServices.isEmpty) {
      emit(const SearchState.empty());
      logW('No services found matching "$query"');
    } else {
      emit(SearchState.searchResults(filteredServices: filteredServices));
      logI('Found ${filteredServices.length} services matching "$query"');
    }
  }

  void clearSearch() {
    if (_allServices.isNotEmpty) {
      emit(SearchState.success(services: _allServices));
    } else {
      emit(const SearchState.initial());
    }
  }
}
