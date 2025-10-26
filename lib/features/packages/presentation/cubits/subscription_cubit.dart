import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/packages/data/models/subscripe_packages_request_body.dart';
import 'package:taskora/features/packages/domain/services/packages_service.dart';
import 'package:taskora/features/packages/presentation/cubits/subscription_state.dart';

class SubscriptionCubit extends Cubit<SubscriptionState> {
  SubscriptionCubit() : super(const SubscriptionState.initial());

  static SubscriptionCubit get(BuildContext context) =>
      BlocProvider.of<SubscriptionCubit>(context);

  final PackagesService _packagesService = di<PackagesService>();

  Future<void> subscribeToPackage({
    required int packageId,
    required Map<String, Map<String, SubscriptionDate>> dates,
    required String paymentMethod,
    double? discountValue,
  }) async {
    emit(const SubscriptionState.loading());

    try {
      final requestBody = SubscripePackagesRequestBody(
        packageId: packageId,
        dates: dates,
        paymentMethod: paymentMethod,
        discountValue: discountValue,
      );

      final response = await _packagesService.subscribeToPackage(requestBody);

      if (response.success) {
        emit(SubscriptionState.success(response: response));
        logI('Package subscription successful');
      } else {
        emit(SubscriptionState.error(message: response.message));
        logW('Package subscription failed: ${response.message}');
      }
    } catch (e) {
      emit(SubscriptionState.error(message: e.toString()));
      logE('Error subscribing to package: $e');
    }
  }
}
