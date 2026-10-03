import 'dart:io';

class CreateAuctionRequestModel {
  // required

  CreateAuctionRequestModel({
    required this.categoryId,
    required this.title,
    required this.price,
    required this.shortDescription,
    required this.description,
    required this.locationLat,
    required this.locationLong,
    required this.date,
    required this.startTime,
    required this.endDate,
    required this.endTime,
    required this.minimumIncrease,
    required this.images,
    this.videoPath,
    // Vehicle-specific fields (optional, for Cars category id=4)
    this.mileage,
    this.fuelType,
    this.transmission,
  });
  final int categoryId;
  final String title;
  final String price;
  final String shortDescription;
  final String description;
  final double locationLat;
  final double locationLong;
  final String date; // Format: YYYY-MM-DD
  final String startTime; // Format: HH:mm
  final String endDate; // Format: YYYY-MM-DD
  final String endTime; // Format: HH:mm
  final String minimumIncrease;
  final File? videoPath; // optional
  final List<File> images;

  // Vehicle-specific fields (optional, only for Cars category id=4)
  final String? mileage;
  final String? fuelType;
  final String? transmission;

  /// Creates a FormData map from the model for API submission
  /// Based on Postman form-data structure
  Map<String, dynamic> toFormData() {
    final formData = <String, dynamic>{
      'category_id': categoryId.toString(),
      'title': title,
      'price': price,
      'short_description': shortDescription,
      'description': description,
      'location[lat]': locationLat.toString(),
      'location[long]': locationLong.toString(),
      'date': date,
      'start_time': startTime,
      'end_date': endDate,
      'end_time': endTime,
      'minimum_increase': minimumIncrease,
    };

    // Add vehicle-specific fields if provided (Cars category id=4)
    if (mileage != null && mileage!.isNotEmpty) {
      formData['mileage'] = mileage!;
    }
    if (fuelType != null && fuelType!.isNotEmpty) {
      formData['fuel_type'] = fuelType!;
    }
    if (transmission != null && transmission!.isNotEmpty) {
      formData['transmission'] = transmission!;
    }

    // Note: video_path and images[] files will be added separately in the repository
    return formData;
  }
}
