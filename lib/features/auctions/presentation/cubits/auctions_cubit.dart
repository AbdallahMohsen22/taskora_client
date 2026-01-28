import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/auctions/data/repositories/auctions_repository.dart';
import 'package:taskora/features/auctions/presentation/cubits/auctions_state.dart';

class AuctionsCubit extends Cubit<AuctionsState> {
  AuctionsCubit() : super(const AuctionsState.initial());

  static AuctionsCubit get(BuildContext context) =>
      BlocProvider.of<AuctionsCubit>(context);

  final AuctionsRepository _auctionsRepository = di<AuctionsRepository>();

  Future<void> loadAuctions({
    int? minPrice,
    int? maxPrice,
    int? categoryId,
  }) async {
    emit(const AuctionsState.loading());

    try {
      final response = await _auctionsRepository.getAllAuctions(
        minPrice: minPrice,
        maxPrice: maxPrice,
        categoryId: categoryId,
      );

      if (response.success ?? false) {
        final auctionsData = response.data;

        if (auctionsData?.data != null && auctionsData!.data!.isNotEmpty) {
          emit(
            AuctionsState.success(
              auctionsData: auctionsData,
            ),
          );
          logI(
            'Loaded ${auctionsData.data?.length} auctions successfully',
          );
        } else {
          emit(const AuctionsState.empty());
          logW('No auctions found');
        }
      } else {
        emit(
          AuctionsState.error(
            message: response.message ?? 'Failed to load auctions',
          ),
        );
        logE('Failed to load auctions: ${response.message}');
      }
    } catch (e, stackTrace) {
      emit(AuctionsState.error(message: e.toString()));
      logE('Error loading auctions: $e');
      logE('Error loading auctions: $stackTrace');
    }
  }

  void refreshAuctions() {
    loadAuctions();
  }
}
