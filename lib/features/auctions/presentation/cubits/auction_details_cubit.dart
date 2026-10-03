import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/auctions/data/models/place_bid_request_body.dart';
import 'package:taskora/features/auctions/data/models/place_bid_response_model.dart';
import 'package:taskora/features/auctions/data/repositories/auctions_repository.dart';
import 'package:taskora/features/auctions/presentation/cubits/auction_details_state.dart';

class AuctionDetailsCubit extends Cubit<AuctionDetailsState> {
  AuctionDetailsCubit() : super(const AuctionDetailsState.initial());

  static AuctionDetailsCubit get(BuildContext context) =>
      BlocProvider.of<AuctionDetailsCubit>(context);

  final AuctionsRepository _auctionsRepository = di<AuctionsRepository>();

  Future<void> loadAuctionDetails(int auctionId) async {
    emit(const AuctionDetailsState.loading());

    try {
      final response = await _auctionsRepository.getOneAuction(auctionId);

      if (response.success) {
        emit(
          AuctionDetailsState.success(
            auctionDetails: response.data,
          ),
        );
        logI('Loaded auction details successfully');

        unawaited(_incrementViewsNumber(auctionId));
      } else {
        emit(
          AuctionDetailsState.error(
            message: response.message,
          ),
        );
        logE('Failed to load auction details: ${response.message}');
      }
    } catch (e) {
      emit(AuctionDetailsState.error(message: e.toString()));
      logE('Error loading auction details: $e');
    }
  }

  void refreshAuctionDetails(int auctionId) {
    loadAuctionDetails(auctionId);
  }

  Future<PlaceBidResponseModel> placeBid(int auctionId, int amount) async {
    try {
      final response = await _auctionsRepository.placeBid(
        auctionId,
        PlaceBidRequestBody(amount: amount),
      );
      if (response.success) {
        refreshAuctionDetails(auctionId);
      }
      return response;
    } catch (e) {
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

  Future<PlaceBidResponseModel> buyNow(int auctionId) async {
    try {
      final response = await _auctionsRepository.buyNow(auctionId);
      if (response.success) {
        refreshAuctionDetails(auctionId);
      }
      return response;
    } catch (e) {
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

  /// Closes the auction immediately and sells to the highest bidder.
  /// Only the auction owner should call this.
  Future<PlaceBidResponseModel> sellNow(
    int auctionId, {
    bool refreshDetails = true,
  }) async {
    try {
      logI('Selling auction: POST v1/auctions/$auctionId/sell-now');
      final response = await _auctionsRepository.sellNow(auctionId);
      logI('Sell auction result: ${response.success} - ${response.message}');
      if (response.success && refreshDetails) {
        refreshAuctionDetails(auctionId);
      }
      return response;
    } catch (e) {
      logE('Failed to sell auction $auctionId: $e');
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

  Future<void> _incrementViewsNumber(int productId) async {
    try {
      await _auctionsRepository.incrementViewsNumber(productId);
      logI('Incremented auction views for id: $productId');
    } catch (error) {
      logW('Failed to increment auction views: $error');
    }
  }
}
