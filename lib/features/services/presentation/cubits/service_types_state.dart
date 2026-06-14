part of 'service_types_cubit.dart';

abstract class ServiceTypesState {
  const ServiceTypesState();
}

class ServiceTypesInitial extends ServiceTypesState {
  const ServiceTypesInitial();
}

class ServiceTypesLoadingState extends ServiceTypesState {
  const ServiceTypesLoadingState();
}

class ServiceTypesLoadedState extends ServiceTypesState {
  const ServiceTypesLoadedState({
    required this.serviceTypes,
    required this.categoryId,
  });

  final List<ServiceTypeItem> serviceTypes;
  final int categoryId;
}

class ServiceTypesErrorState extends ServiceTypesState {
  const ServiceTypesErrorState({
    required this.message,
    required this.categoryId,
  });

  final String message;
  final int categoryId;
}
