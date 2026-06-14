import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/features/auctions/data/models/place_bid_request_body.dart';
import 'package:taskora/features/auctions/data/models/place_bid_response_model.dart';
import 'package:taskora/features/auctions/data/repositories/auctions_repository.dart';
import 'package:taskora/features/auctions/presentation/cubits/auction_bids_state.dart';

class AuctionBidsCubit extends Cubit<AuctionBidsState> {
  AuctionBidsCubit() : super(const AuctionBidsState.initial());

  final AuctionsRepository _auctionsRepository = di<AuctionsRepository>();

  Future<void> loadBids(int auctionId) async {
    emit(const AuctionBidsState.loading());
    try {
      final response = await _auctionsRepository.getAuctionBids(auctionId);
      if (response.success) {
        emit(AuctionBidsState.success(bids: response.data));
      } else {
        emit(AuctionBidsState.error(message: response.message));
      }
    } catch (e) {
      emit(AuctionBidsState.error(message: e.toString()));
    }
  }

  Future<PlaceBidResponseModel> placeBid(int auctionId, int amount) async {
    state.maybeWhen(
      success: (bids, _) => emit(AuctionBidsState.success(bids: bids, isPlacingBid: true)),
      orElse: () {},
    );

    try {
      final response = await _auctionsRepository.placeBid(
        auctionId,
        PlaceBidRequestBody(amount: amount),
      );
      
      if (response.success) {
        // Reload bids list
        final bidsResponse = await _auctionsRepository.getAuctionBids(auctionId);
        if (bidsResponse.success) {
          emit(AuctionBidsState.success(bids: bidsResponse.data, isPlacingBid: false));
        } else {
          // Fallback if list fetch fails but bid succeeded
          state.maybeWhen(
            success: (bids, _) => emit(AuctionBidsState.success(bids: bids, isPlacingBid: false)),
            orElse: () => emit(AuctionBidsState.error(message: bidsResponse.message)),
          );
        }
      } else {
        state.maybeWhen(
          success: (bids, _) => emit(AuctionBidsState.success(bids: bids, isPlacingBid: false)),
          orElse: () {},
        );
      }
      return response;
} catch (e) {
      state.maybeWhen(
        success: (bids, _) => emit(AuctionBidsState.success(bids: bids, isPlacingBid: false)),
        orElse: () {},
      );
      if (e is DioException && e.response?.data != null) {
        try {
          final data = e.response!.data;
          if (data is Map<String, dynamic>) {
            return PlaceBidResponseModel.fromJson(data);
          }
        } catch (_) {}
      }
      return PlaceBidResponseModel(
        success: false,
        message: e.toString(),
      );
    }
  }
}
