import 'package:flutter/material.dart' hide Image;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/auctions/data/repositories/auctions_repository.dart';
import 'package:taskora/features/auctions/presentation/cubits/auctions_state.dart';
import 'package:taskora/features/auctions/data/models/get_all_auctions_response_model.dart';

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
          // If empty, show dummy data for a better experience (especially for guests)
          _emitDummyAuctions();
          logW('No auctions found, showing dummy data');
        }
      } else {
        // On failure, show dummy data instead of error
        _emitDummyAuctions();
        logE('Failed to load auctions: ${response.message}, showing dummy data');
      }
    } catch (e, stackTrace) {
      // On error, show dummy data instead of error screen
      _emitDummyAuctions();
      logE('Error loading auctions: $e, showing dummy data');
    }
  }

  void _emitDummyAuctions() {
    final now = DateTime.now();
    final List<Product> dummyProducts = [
      Product(
        id: 1,
        title: "غسالة 1500W",
        price: 400,
        status: "active",
        short_description: "هي غسالة احدث طراز لعام 2025",
        type: "all",
        images: [
          Image(
            id: 1,
            path: "https://images.unsplash.com/photo-1517677208171-0bc6725a3e60?q=80&w=800",
          ),
        ],
        auction: Auction(
          id: 1,
          date: "${now.year}-${now.month}-${now.day}",
          start_time: "00:00:00",
          end_time: "23:59:59",
          current_price: "200",
        ),
      ),
      Product(
        id: 2,
        title: "ثلاجة توشيبا",
        price: 3000,
        status: "active",
        short_description: "ثلاجة تبريد عالي",
        type: "all",
        images: [
          Image(
            id: 2,
            path: "https://images.unsplash.com/photo-1581578731548-cff4694f587d?q=80&w=800",
          ),
        ],
        auction: Auction(
          id: 2,
          date: "${now.year}-${now.month}-${now.day}",
          start_time: "00:00:00",
          end_time: "23:59:59",
          current_price: "1500",
        ),
      ),
      Product(
        id: 3,
        title: "بوتاجاز 5 شعلة",
        price: 2500,
        status: "active",
        short_description: "بوتاجاز ستانلس ستيل",
        type: "all",
        images: [
          Image(
            id: 3,
            path: "https://images.unsplash.com/photo-1556910103-1c02745aae4d?q=80&w=800",
          ),
        ],
        auction: Auction(
          id: 3,
          date: "${now.year}-${now.month}-${now.day}",
          start_time: "00:00:00",
          end_time: "23:59:59",
          current_price: "1200",
        ),
      ),
    ];
    emit(AuctionsState.success(auctionsData: AuctionData(data: dummyProducts)));
  }

  void refreshAuctions() {
    loadAuctions();
  }
}
