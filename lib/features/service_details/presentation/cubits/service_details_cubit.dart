import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/service_details/domain/services/service_details_service.dart';
import 'package:taskora/features/service_details/presentation/cubits/service_details_state.dart';

class ServiceDetailsCubit extends Cubit<ServiceDetailsState> {
  ServiceDetailsCubit() : super(const ServiceDetailsState.initial());

  static ServiceDetailsCubit get(BuildContext context) =>
      BlocProvider.of<ServiceDetailsCubit>(context);

  final ServiceDetailsService _serviceDetailsService =
      di<ServiceDetailsService>();

  Future<void> loadServiceDetails(int serviceId) async {
    emit(const ServiceDetailsState.loading());

    try {
      final serviceDetails = await _serviceDetailsService.getServiceDetails(
        serviceId,
      );

      if (serviceDetails != null) {
        emit(ServiceDetailsState.success(serviceDetails: serviceDetails));
        logI('Loaded service details successfully for service ID: $serviceId');
      } else {
        emit(const ServiceDetailsState.empty());
        logW('No service details found for service ID: $serviceId');
      }
    } catch (e) {
      emit(ServiceDetailsState.error(message: e.toString()));
      logE('Error loading service details: $e');
    }
  }

  void refreshServiceDetails(int serviceId) {
    loadServiceDetails(serviceId);
  }
}
