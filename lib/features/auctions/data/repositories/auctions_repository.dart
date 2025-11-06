import 'package:dio/dio.dart';
import 'package:path/path.dart' as path;
import 'package:taskora/core/constants/api_constants.dart';
import 'package:taskora/core/extensions/string_extensions.dart';
import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/auctions/data/create_auction_request_model.dart';
import 'package:taskora/features/auctions/data/models/create_auction_response_model.dart';

class AuctionsRepository {
  const AuctionsRepository(this._apiClient, this._dio);

  // Keep _apiClient for potential future use with other endpoints
  // ignore: unused_field
  final ApiClient _apiClient;
  final Dio _dio;

  Future<CreateAuctionResponseModel> createAuction(
    CreateAuctionRequestModel request,
  ) async {
    // Sanitize all string fields to ensure valid UTF-8 encoding
    // This prevents "Malformed UTF-8 characters" errors from the server
    final sanitizedTitle = request.title.sanitizeForUtf8();
    final sanitizedPrice = request.price.sanitizeForUtf8();
    final sanitizedShortDescription = request.shortDescription
        .sanitizeForUtf8();
    final sanitizedDescription = request.description.sanitizeForUtf8();
    final sanitizedDate = request.date.sanitizeForUtf8();
    final sanitizedStartTime = request.startTime.sanitizeForUtf8();
    final sanitizedMinimumIncrease = request.minimumIncrease.sanitizeForUtf8();
    final sanitizedLocationLat = request.locationLat
        .toString()
        .sanitizeForUtf8();
    final sanitizedLocationLong = request.locationLong
        .toString()
        .sanitizeForUtf8();

    // Create FormData manually to ensure proper UTF-8 encoding
    final formData = FormData();

    // Add all text fields with sanitized values
    formData.fields.addAll([
      MapEntry('category_id', request.categoryId.toString()),
      MapEntry('title', sanitizedTitle),
      MapEntry('price', sanitizedPrice),
      MapEntry('short_description', sanitizedShortDescription),
      MapEntry('description', sanitizedDescription),
      MapEntry('location[lat]', sanitizedLocationLat),
      MapEntry('location[long]', sanitizedLocationLong),
      MapEntry('date', sanitizedDate),
      MapEntry('start_time', sanitizedStartTime),
      MapEntry('minimum_increase', sanitizedMinimumIncrease),
    ]);

    // Add image files with sanitized filenames
    for (final imageFile in request.images) {
      // Get the original filename and sanitize it
      final originalFilename = path.basename(imageFile.path);
      final sanitizedFilename = originalFilename.sanitizeForUtf8();

      // If filename changed, use a safe fallback
      final safeFilename =
          sanitizedFilename.isEmpty || sanitizedFilename != originalFilename
          ? 'image_${request.images.indexOf(imageFile)}.${path.extension(imageFile.path).replaceFirst('.', '')}'
          : sanitizedFilename;

      formData.files.add(
        MapEntry(
          'images[]',
          await MultipartFile.fromFile(
            imageFile.path,
            filename: safeFilename,
          ),
        ),
      );
    }

    // Make the request directly using Dio for full control over encoding
    // Note: Dio automatically sets Content-Type for FormData, but we ensure UTF-8 charset
    final response = await _dio.post(
      ApiConstants.createAuctionEndPoint,
      data: formData,
      options: Options(
        contentType: 'multipart/form-data; charset=utf-8',
      ),
    );

    return CreateAuctionResponseModel.fromJson(response.data);
  }
}
