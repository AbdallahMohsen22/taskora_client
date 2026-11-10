import 'dart:io';

class CreateAdvertisementRequestModel {
  CreateAdvertisementRequestModel({
    required this.categoryId,
    required this.title,
    required this.price,
    required this.shortDescription,
    required this.description,
    required this.locationLat,
    required this.locationLong,
    required this.isDistinct,
    required this.images,
    this.videoPath,
  });

  final int categoryId;
  final String title;
  final String price;
  final String shortDescription;
  final String description;
  final double locationLat;
  final double locationLong;
  final int isDistinct; // 0 or 1
  final List<File> images; // sent as images[]

  /// Optional ad video, sent as the `video_path` file part.
  final File? videoPath;

  bool get hasVideo => videoPath != null;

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

    // Note: images[] and the optional video_path files are added as
    // multipart files by the API client.
    return formData;
  }
}
