import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/ads/data/models/one_advertisement_details_response_model.dart' as model;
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
        _emitDummyAdDetails(advertisementId);
        logE('Failed to load advertisement details: ${response.message}, showing dummy data');
      }
    } catch (e) {
      _emitDummyAdDetails(advertisementId);
      logE('Error loading advertisement details: $e, showing dummy data');
    }
  }

  void _emitDummyAdDetails(int id) {
    final now = DateTime.now();
    final dummyDetail = model.AdvertisementDetails(
      id: id,
      title: "غسالة 1500W",
      price: 400,
      status: "active",
      shortDescription: "هي غسالة احدث طراز لعام 2025",
      description: "هذا وصف تجريبي للغسالة الحديثة لعام 2025. تتميز بتوفير الطاقة والهدوء التام اثناء التشغيل.",
      type: "daily",
      createdAt: "${now.year}-${now.month}-${now.day}",
      images: [
        model.AdvertisementImage(
          id: 1,
          path: "https://images.unsplash.com/photo-1517677208171-0bc6725a3e60?q=80&w=800",
        ),
      ],
      user: model.AdvertisementUser(
        id: 1,
        firstName: "Guest",
        lastName: "User",
        phone: "0123456789",
      ),
    );
    emit(AdDetailsState.success(advertisementDetails: dummyDetail));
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
