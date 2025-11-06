import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/auctions/data/create_auction_request_model.dart';
import 'package:taskora/features/auctions/data/repositories/auctions_repository.dart';
import 'package:taskora/features/auctions/presentation/cubits/create_auction_state.dart';

class CreateAuctionCubit extends Cubit<CreateAuctionState> {
  CreateAuctionCubit() : super(const CreateAuctionState.initial());

  static CreateAuctionCubit get(BuildContext context) =>
      BlocProvider.of<CreateAuctionCubit>(context);

  final AuctionsRepository _auctionsRepository = di<AuctionsRepository>();

  Future<void> createAuction(
    CreateAuctionRequestModel request,
  ) async {
    emit(const CreateAuctionState.loading());

    try {
      final response = await _auctionsRepository.createAuction(request);

      if (response.success == true) {
        emit(
          CreateAuctionState.success(
            message: response.message.isNotEmpty
                ? response.message
                : 'Auction created successfully',
          ),
        );
        logI('Auction created successfully');
      } else {
        emit(
          CreateAuctionState.error(
            message: response.message.isNotEmpty
                ? response.message
                : 'Failed to create auction',
          ),
        );
        logE('Failed to create auction: ${response.message}');
      }
    } on DioException catch (e) {
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      emit(CreateAuctionState.error(message: errorMessage));
      logE('Dio error creating auction: $errorMessage');
    } catch (e) {
      emit(CreateAuctionState.error(message: e.toString()));
      logE('Error creating auction: $e');
    }
  }

  String _extractErrorMessage(dynamic data) {
    if (data == null) {
      return 'Network error occurred';
    }

    if (data is Map<String, dynamic>) {
      final message = data['message'];
      if (message != null && message is String) {
        // Check if it's a UTF-8 encoding error
        if (message.contains('Malformed UTF-8') ||
            message.contains('incorrectly encoded')) {
          return 'Invalid characters detected. Please check your input and try again.';
        }
        return message;
      }

      // Try to extract error from nested structures
      final error = data['error'];
      if (error != null && error is String) {
        return error;
      }
    }

    // If data is a string, return it directly
    if (data is String) {
      if (data.contains('Malformed UTF-8') ||
          data.contains('incorrectly encoded')) {
        return 'Invalid characters detected. Please check your input and try again.';
      }
      return data;
    }

    return 'An error occurred while creating the auction';
  }

  void reset() {
    emit(const CreateAuctionState.initial());
  }
}
