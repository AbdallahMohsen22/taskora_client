import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/ads/data/repositories/advertisements_repository.dart';
import 'package:taskora/features/ads/presentation/cubits/ad_details_state.dart';

class AdDetailsCubit extends Cubit<AdDetailsState> {
  AdDetailsCubit() : super(const AdDetailsState.initial());

  static AdDetailsCubit get(BuildContext context) =>
      BlocProvider.of<AdDetailsCubit>(context);

  final AdvertisementsRepository _advertisementsRepository =
      di<AdvertisementsRepository>();

  Future<void> loadAdvertisementDetails(int advertisementId) async {
    emit(const AdDetailsState.loading());

    try {
      final response = await _advertisementsRepository.getOneAdvertisement(
        advertisementId,
      );

      if (response.success ?? false && response.data != null) {
        emit(
          AdDetailsState.success(
            advertisementDetails: response.data!,
          ),
        );
        logI('Loaded advertisement details successfully');

        unawaited(_incrementViewsNumber(advertisementId));
      } else {
        emit(
          AdDetailsState.error(
            message: response.message ?? 'Failed to load advertisement details',
          ),
        );
        logE('Failed to load advertisement details: ${response.message}');
      }
    } catch (e) {
      emit(AdDetailsState.error(message: e.toString()));
      logE('Error loading advertisement details: $e');
    }
  }

  void refreshAdvertisementDetails(int advertisementId) {
    loadAdvertisementDetails(advertisementId);
  }

  Future<void> _incrementViewsNumber(int productId) async {
    try {
      await _advertisementsRepository.incrementViewsNumber(productId);
      logI('Incremented advertisement views for id: $productId');
    } catch (error) {
      logW('Failed to increment advertisement views: $error');
    }
  }
}
