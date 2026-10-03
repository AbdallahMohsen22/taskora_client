import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/auctions/data/create_auction_request_model.dart';
import 'package:taskora/features/auctions/presentation/cubits/create_auction_state.dart';

class CreateAuctionCubit extends Cubit<CreateAuctionState> {
  CreateAuctionCubit() : super(const CreateAuctionState.initial());

  static CreateAuctionCubit get(BuildContext context) =>
      BlocProvider.of<CreateAuctionCubit>(context);

  final ApiClient _apiClient = di<ApiClient>();

  /// Converts Arabic-Indic numerals (٠١٢٣٤٥٦٧٨٩) to ASCII numerals (0-9)
  String _convertArabicIndicToAscii(String value) {
    const arabicIndic = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    const ascii = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];

    var result = value;
    for (var i = 0; i < arabicIndic.length; i++) {
      result = result.replaceAll(arabicIndic[i], ascii[i]);
    }
    return result;
  }

  /// Ensures a string is valid UTF-8 by encoding and decoding it
  /// This prevents "Malformed UTF-8 characters" errors from the server
  String _ensureValidUtf8(String value) {
    if (value.isEmpty) return value;

    try {
      // First, try to encode and decode to validate UTF-8
      final bytes = utf8.encode(value);
      final decoded = utf8.decode(bytes, allowMalformed: false);

      // Verify it can be re-encoded
      final reEncoded = utf8.encode(decoded);
      utf8.decode(reEncoded, allowMalformed: false);

      return decoded;
    } catch (e) {
      logE(
        'UTF-8 encoding issue detected in value: ${value.substring(0, value.length > 50 ? 50 : value.length)}...',
      );

      // If strict decoding fails, use allowMalformed to replace invalid sequences
      try {
        final bytes = utf8.encode(value);
        final decoded = utf8.decode(bytes, allowMalformed: true);
        // Remove replacement characters (U+FFFD) that indicate malformed sequences
        final cleaned = decoded.replaceAll('\uFFFD', '');
        if (cleaned != value) {
          logE('Cleaned UTF-8 string: removed invalid characters');
        }
        return cleaned;
      } catch (_) {
        // If still fails, filter out invalid runes
        final validRunes = <int>[];
        for (final rune in value.runes) {
          // Valid Unicode scalar values (excluding surrogates)
          if ((rune >= 0 && rune <= 0xD7FF) ||
              (rune >= 0xE000 && rune <= 0x10FFFF)) {
            validRunes.add(rune);
          }
        }
        final cleaned = String.fromCharCodes(validRunes);
        logE('Filtered invalid runes from string');
        return cleaned;
      }
    }
  }

  Future<void> createAuction(
    CreateAuctionRequestModel request,
  ) async {
    emit(const CreateAuctionState.loading());

    try {
      // Prepare and log all inputs
      final categoryId = request.categoryId;
      final title = _ensureValidUtf8(request.title);
      final price = _ensureValidUtf8(request.price);
      final shortDescription = _ensureValidUtf8(request.shortDescription);
      final description = _ensureValidUtf8(request.description);
      final locationLat = _ensureValidUtf8(request.locationLat.toString());
      final locationLong = _ensureValidUtf8(request.locationLong.toString());
      // Convert Arabic-Indic numerals to ASCII for date format (e.g., ٢٠٢٤-٠١-٠١ -> 2024-01-01)
      final date = _ensureValidUtf8(
        _convertArabicIndicToAscii(request.date),
      );
      // Convert Arabic-Indic numerals to ASCII for time format (e.g., ٠٨:٠٠ -> 08:00)
      final startTime = _ensureValidUtf8(
        _convertArabicIndicToAscii(request.startTime),
      );
      final endDate = _ensureValidUtf8(
        _convertArabicIndicToAscii(request.endDate),
      );
      final endTime = _ensureValidUtf8(
        _convertArabicIndicToAscii(request.endTime),
      );
      final minimumIncrease = _ensureValidUtf8(request.minimumIncrease);
      String? vehicleValue(String? value) {
        if (categoryId != 4 || value == null || value.trim().isEmpty) {
          return null;
        }
        return _ensureValidUtf8(value.trim());
      }

      final rawMileage = vehicleValue(request.mileage);
      final mileage = rawMileage == null
          ? null
          : _convertArabicIndicToAscii(rawMileage);
      final fuelType = vehicleValue(request.fuelType);
      final transmission = vehicleValue(request.transmission);

      // Log all inputs for debugging
      logI('=== Creating Auction - Input Data ===');
      logI('categoryId: $categoryId');
      logI('title: $title (length: ${title.length})');
      logI('price: $price');
      logI(
        'shortDescription: $shortDescription (length: ${shortDescription.length})',
      );
      logI('description: $description (length: ${description.length})');
      logI('locationLat: $locationLat');
      logI('locationLong: $locationLong');
      logI('date: $date');
      logI('startTime: $startTime');
      logI('endDate: $endDate');
      logI('endTime: $endTime');
      logI('minimumIncrease: $minimumIncrease');
      logI('mileage: $mileage');
      logI('fuel_type: $fuelType');
      logI('transmission: $transmission');
      logI('images count: ${request.images.length}');
      for (var i = 0; i < request.images.length; i++) {
        logI('  image[$i]: ${request.images[i].path}');
      }
      logI('=====================================');

      final response = await _apiClient.createAuction(
        categoryId,
        title,
        price,
        shortDescription,
        description,
        locationLat,
        locationLong,
        date,
        startTime,
        endDate,
        endTime,
        minimumIncrease,
        request.images,
        mileage,
        fuelType,
        transmission,
      );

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
    } on DioException catch (e, stackTrace) {
      final response = e.response;
      final data = response?.data;
      final errorMessage = _extractErrorMessage(data);
      emit(CreateAuctionState.error(message: errorMessage));
      logE('Dio error creating auction: $errorMessage');
      logE('Dio error creating auction: $stackTrace');
    } catch (e) {
      emit(CreateAuctionState.error(message: e.toString()));
      logE('Error creating auction: $e');
    }
  }

  String _extractErrorMessage(dynamic data) {
    if (data == null) {
      return 'Network error occurred. Please check your connection and try again.';
    }

    if (data is Map<String, dynamic>) {
      // Try to extract message from various possible locations
      final message = data['message'] ?? data['error'] ?? data['errors'];

      if (message != null) {
        final messageStr = message is String
            ? message
            : message is List
            ? message.join(', ')
            : message.toString();

        return messageStr;
      }

      // Try to extract error from nested structures
      if (data.containsKey('data') && data['data'] is Map) {
        final nestedData = data['data'] as Map<String, dynamic>;
        final nestedMessage = nestedData['message'] ?? nestedData['error'];
        if (nestedMessage != null && nestedMessage is String) {
          return nestedMessage;
        }
      }
    }

    // If data is a string, return it directly
    if (data is String) {
      return data;
    }

    return 'An error occurred while creating the auction. Please try again.';
  }

  void reset() {
    emit(const CreateAuctionState.initial());
  }
}
