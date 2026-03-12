import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/auctions/data/models/one_auction_details_response_model.dart' as model;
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
        _emitDummyAuctionDetails(auctionId);
        logE('Failed to load auction details: ${response.message}, showing dummy data');
      }
    } catch (e) {
      _emitDummyAuctionDetails(auctionId);
      logE('Error loading auction details: $e, showing dummy data');
    }
  }

  void _emitDummyAuctionDetails(int id) {
    final now = DateTime.now();
    final dummyDetail = model.AuctionDetailsData(
      id: id,
      title: "غسالة 1500W",
      price: 400,
      status: "active",
      shortDescription: "هي غسالة احدث طراز لعام 2025",
      description: "هذا وصف تجريبي للغسالة الحديثة لعام 2025. تتميز بتوفير الطاقة والهدوء التام اثناء التشغيل.",
      type: "all",
      createdAt: "${now.year}-${now.month}-${now.day}",
      images: [
        model.ImageModel(
          id: 1,
          path: "https://images.unsplash.com/photo-1517677208171-0bc6725a3e60?q=80&w=800",
          imageableType: "Product",
          imageableId: id,
        ),
      ],
      auction: model.AuctionModel(
        id: 1,
        date: "${now.year}-${now.month}-${now.day}",
        startTime: "00:00:00",
        endTime: "23:59:59",
        currentPrice: "200",
      ),
      user: model.UserModel(
        id: 1,
        firstName: "Guest",
        lastName: "User",
        phone: "0123456789",
      ),
      reviews: [],
      comments: [],
      auctionBids: [],
    );
    emit(AuctionDetailsState.success(auctionDetails: dummyDetail));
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
