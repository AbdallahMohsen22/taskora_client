import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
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

  Future<void> _incrementViewsNumber(int productId) async {
    try {
      await _auctionsRepository.incrementViewsNumber(productId);
      logI('Incremented auction views for id: $productId');
    } catch (error) {
      logW('Failed to increment auction views: $error');
    }
  }
}
