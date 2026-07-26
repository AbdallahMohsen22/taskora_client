import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:taskora/features/service_details/data/models/additional_services_response_model.dart';
import 'package:taskora/features/service_details/data/models/services_details_response_model.dart';

part 'service_details_state.freezed.dart';

@freezed
sealed class ServiceDetailsState with _$ServiceDetailsState {
  const factory ServiceDetailsState.initial() = _Initial;
  const factory ServiceDetailsState.loading() = _Loading;
  const factory ServiceDetailsState.success({
    required ServicesDetailsData servicesDetailsData,
    @Default([]) List<AdditionalService> additionalServices,
  }) = _Success;
  const factory ServiceDetailsState.empty() = _Empty;
  const factory ServiceDetailsState.error({
    required String message,
  }) = _Error;
}
