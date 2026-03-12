import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/ads/data/repositories/advertisements_repository.dart';
import 'package:taskora/features/ads/presentation/cubits/advertisements_state.dart';
import 'package:taskora/features/ads/data/models/get_all_advertisement_response_model.dart' as model;

class AdvertisementsCubit extends Cubit<AdvertisementsState> {
  AdvertisementsCubit() : super(const AdvertisementsState.initial());

  static AdvertisementsCubit get(BuildContext context) =>
      BlocProvider.of<AdvertisementsCubit>(context);

  final AdvertisementsRepository _advertisementsRepository =
      di<AdvertisementsRepository>();

  Future<void> loadAdvertisements({
    int? minPrice,
    int? maxPrice,
    int? categoryId,
  }) async {
    emit(const AdvertisementsState.loading());

    try {
      final response = await _advertisementsRepository.getAllAdvertisements(
        minPrice: minPrice,
        maxPrice: maxPrice,
        categoryId: categoryId,
      );

      if ((response.success ?? false) && response.data != null) {
        final advertisementsData = response.data!;

        if (advertisementsData.data != null &&
            advertisementsData.data!.isNotEmpty) {
          emit(
            AdvertisementsState.success(
              advertisementsData: advertisementsData,
            ),
          );
          logI(
            'Loaded ${advertisementsData.data!.length} advertisements successfully',
          );
        } else {
          _emitDummyAds();
          logW('No advertisements found, showing dummy data');
        }
      } else {
        _emitDummyAds();
        logE('Failed to load advertisements: ${response.message}, showing dummy data');
      }
    } catch (e) {
      _emitDummyAds();
      logE('Error loading advertisements: $e, showing dummy data');
    }
  }

  void _emitDummyAds() {
    final now = DateTime.now();
    final dummyAds = [
      model.Advertisement(
        id: 1,
        title: "غسالة 1500W",
        price: 400,
        status: "active",
        shortDescription: "هي غسالة احدث طراز لعام 2025",
        type: "daily",
        createdAt: "${now.year}-${now.month}-${now.day}",
        images: [
          model.AdvertisementImage(
            id: 1,
            path: "https://images.unsplash.com/photo-1517677208171-0bc6725a3e60?q=80&w=800",
          ),
        ],
      ),
      model.Advertisement(
        id: 2,
        title: "تكييف مركزي",
        price: 5000,
        status: "active",
        shortDescription: "تكييف قوة 5 حصان",
        type: "weekly",
        createdAt: "${now.year}-${now.month}-${now.day}",
        images: [
          model.AdvertisementImage(
            id: 2,
            path: "https://images.unsplash.com/photo-1581578731548-cff4694f587d?q=80&w=800",
          ),
        ],
      ),
      model.Advertisement(
        id: 3,
        title: "ثلاجة توشيبا",
        price: 3500,
        status: "active",
        shortDescription: "ثلاجة تبريد عالي وتوفير طاقة",
        type: "daily",
        createdAt: "${now.year}-${now.month}-${now.day}",
        images: [
          model.AdvertisementImage(
            id: 3,
            path: "https://images.unsplash.com/photo-1556910103-1c02745aae4d?q=80&w=800",
          ),
        ],
      ),
    ];
    emit(
      AdvertisementsState.success(
        advertisementsData: model.AdvertisementData(data: dummyAds),
      ),
    );
  }

  void refreshAdvertisements() {
    loadAdvertisements();
  }
}
