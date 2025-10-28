import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/service_details/data/models/additional_services_response_model.dart';
import 'package:taskora/features/service_details/data/models/services_details_response_model.dart';
import 'package:taskora/features/service_details/domain/services/service_details_service.dart';
import 'package:taskora/features/service_details/presentation/cubits/service_details_state.dart';

class ServiceDetailsCubit extends Cubit<ServiceDetailsState> {
  ServiceDetailsCubit() : super(const ServiceDetailsState.initial());

  static ServiceDetailsCubit get(BuildContext context) =>
      BlocProvider.of<ServiceDetailsCubit>(context);

  final ServiceDetailsService _serviceDetailsService =
      di<ServiceDetailsService>();

  Future<void> loadServiceDetails(int serviceId, {int? nearestBranchId}) async {
    emit(const ServiceDetailsState.loading());

    try {
      // Load service details
      final serviceDetails = await _serviceDetailsService.getServiceDetails(
        serviceId,
      );

      if (serviceDetails != null) {
        // Load additional services if nearestBranchId is provided
        List<AdditionalService> additionalServices = [];
        if (nearestBranchId != null) {
          final additionalServicesResult = await _serviceDetailsService
              .getAdditionalServices(
                serviceId,
                nearestBranchId,
              );
          additionalServices = additionalServicesResult ?? [];
        }

        emit(
          ServiceDetailsState.success(
            servicesDetailsData: ServicesDetailsData(
              serviceDetails: serviceDetails,
              nearestBranchId: nearestBranchId,
            ),
            additionalServices: additionalServices,
          ),
        );
        logI(
          'Loaded service details and ${additionalServices.length} additional services for service ID: $serviceId',
        );
      } else {
        emit(const ServiceDetailsState.empty());
        logW('No service details found for service ID: $serviceId');
      }
    } catch (e) {
      emit(ServiceDetailsState.error(message: e.toString()));
      logE('Error loading service details: $e');
    }
  }

  Future<void> loadAdditionalServices(
    int serviceId,
    int nearestBranchId,
  ) async {
    try {
      final additionalServices = await _serviceDetailsService
          .getAdditionalServices(
            serviceId,
            nearestBranchId,
          );

      if (additionalServices != null) {
        // Update the current state with additional services
        state.whenOrNull(
          success: (servicesDetailsData, currentAdditionalServices) {
            emit(
              ServiceDetailsState.success(
                servicesDetailsData: servicesDetailsData,
                additionalServices: additionalServices,
              ),
            );
          },
        );
        logI(
          'Loaded ${additionalServices.length} additional services for service ID: $serviceId',
        );
      }
    } catch (e) {
      logE('Error loading additional services: $e');
    }
  }

  void refreshServiceDetails(int serviceId, {int? nearestBranchId}) {
    loadServiceDetails(serviceId, nearestBranchId: nearestBranchId);
  }
}
