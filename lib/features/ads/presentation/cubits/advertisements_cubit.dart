import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/ads/data/repositories/advertisements_repository.dart';
import 'package:taskora/features/ads/presentation/cubits/advertisements_state.dart';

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
          emit(const AdvertisementsState.empty());
          logW('No advertisements found');
        }
      } else {
        emit(
          AdvertisementsState.error(
            message: response.message ?? 'Failed to load advertisements',
          ),
        );
        logE('Failed to load advertisements: ${response.message}');
      }
    } catch (e) {
      emit(AdvertisementsState.error(message: e.toString()));
      logE('Error loading advertisements: $e');
    }
  }

  void refreshAdvertisements() {
    loadAdvertisements();
  }
}
