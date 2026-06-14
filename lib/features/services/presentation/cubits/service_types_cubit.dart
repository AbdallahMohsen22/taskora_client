import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/features/main/home/data/repositories/categories_repository.dart';
import 'package:taskora/features/services/data/models/get_service_types_response_model.dart';

part 'service_types_state.dart';

class ServiceTypesCubit extends Cubit<ServiceTypesState> {
  ServiceTypesCubit(this._categoriesRepository)
      : super(const ServiceTypesInitial());

  final CategoriesRepository _categoriesRepository;

  Future<void> getServiceTypes(int categoryId) async {
    emit(const ServiceTypesLoadingState());

    try {
      final response = await _categoriesRepository.getServiceTypes(categoryId);

      if (response.success ?? false) {
        emit(
          ServiceTypesLoadedState(
            serviceTypes: response.data ?? [],
            categoryId: categoryId,
          ),
        );
      } else {
        emit(
          ServiceTypesErrorState(
            message: response.message ?? 'Failed to load service types',
            categoryId: categoryId,
          ),
        );
      }
    } on DioException catch (e) {
      final data = e.response?.data;
      final msg = _extractError(data);
      emit(ServiceTypesErrorState(message: msg, categoryId: categoryId));
    } catch (e) {
      emit(
        ServiceTypesErrorState(
          message: e.toString(),
          categoryId: categoryId,
        ),
      );
    }
  }

  String _extractError(dynamic data) {
    if (data is Map<String, dynamic>) {
      if (data.containsKey('message')) return data['message'].toString();
      if (data.containsKey('error')) return data['error'].toString();
    }
    return 'An error occurred';
  }
}
