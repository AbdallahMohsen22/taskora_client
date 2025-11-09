import 'dart:io';

class CreateAdvertisementRequestModel {
  final int categoryId;
  final String title;
  final String price;
  final String shortDescription;
  final String description;
  final double locationLat;
  final double locationLong;
  final int isDistinct; // 0 or 1
  final File? videoPath; // optional
  final List<File> images; // required

  CreateAdvertisementRequestModel({
    required this.categoryId,
    required this.title,
    required this.price,
    required this.shortDescription,
    required this.description,
    required this.locationLat,
    required this.locationLong,
    required this.isDistinct,
    this.videoPath,
    required this.images,
  });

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
      'is_distinct': isDistinct.toString(),
    };

    // Note: video_path and images[] files will be added separately in the repository
    return formData;
  }
}


