import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/shared/enums.dart';

class AdvertisementFormDataCubit extends Cubit<AdvertisementFormData> {
  AdvertisementFormDataCubit() : super(AdvertisementFormData());

  static AdvertisementFormDataCubit get(BuildContext context) =>
      BlocProvider.of<AdvertisementFormDataCubit>(context);

  void updateStep1Data({
    int? categoryId,
    String? title,
    String? shortDescription,
    String? description,
    ListingStatus? status,
  }) {
    final current = state;
    emit(
      current.copyWith(
        categoryId: categoryId ?? current.categoryId,
        title: title ?? current.title,
        shortDescription: shortDescription ?? current.shortDescription,
        description: description ?? current.description,
        status: status ?? current.status,
      ),
    );
  }

  void updateStep2Data({
    String? purpose,
    String? price,
    String? priceType1,
    String? priceType2,
    bool? isFeatured,
    List<File>? images,
    File? video,
    bool? agreeToTerms,
    double? locationLat,
    double? locationLong,
  }) {
    final current = state;
    emit(
      current.copyWith(
        purpose: purpose ?? current.purpose,
        price: price ?? current.price,
        priceType1: priceType1 ?? current.priceType1,
        priceType2: priceType2 ?? current.priceType2,
        isFeatured: isFeatured ?? current.isFeatured,
        images: images ?? current.images,
        video: video ?? current.video,
        agreeToTerms: agreeToTerms ?? current.agreeToTerms,
        locationLat: locationLat ?? current.locationLat,
        locationLong: locationLong ?? current.locationLong,
      ),
    );
  }

  /// Removes the optional video (copyWith can't set it back to null).
  void clearVideo() {
    emit(state.copyWith(clearVideo: true));
  }

  void reset() {
    emit(AdvertisementFormData());
  }
}

class AdvertisementFormData {
  AdvertisementFormData({
    this.categoryId,
    this.title,
    this.shortDescription,
    this.description,
    this.status,
    this.purpose,
    this.price,
    this.priceType1,
    this.priceType2,
    this.isFeatured = false,
    this.images = const [],
    this.video,
    this.agreeToTerms = false,
    this.locationLat,
    this.locationLong,
  });
  // Step 1 data
  final int? categoryId;
  final String? title;
  final String? shortDescription;
  final String? description;
  final ListingStatus? status;

  // Step 2 data
  final String? purpose;
  final String? price;
  final String? priceType1;
  final String? priceType2;
  final bool isFeatured;
  final List<File> images;
  final File? video;
  final bool agreeToTerms;
  final double? locationLat;
  final double? locationLong;

  AdvertisementFormData copyWith({
    int? categoryId,
    String? title,
    String? shortDescription,
    String? description,
    ListingStatus? status,
    String? purpose,
    String? price,
    String? priceType1,
    String? priceType2,
    bool? isFeatured,
    List<File>? images,
    File? video,
    bool? agreeToTerms,
    double? locationLat,
    double? locationLong,
    bool clearVideo = false,
  }) {
    return AdvertisementFormData(
      categoryId: categoryId ?? this.categoryId,
      title: title ?? this.title,
      shortDescription: shortDescription ?? this.shortDescription,
      description: description ?? this.description,
      status: status ?? this.status,
      purpose: purpose ?? this.purpose,
      price: price ?? this.price,
      priceType1: priceType1 ?? this.priceType1,
      priceType2: priceType2 ?? this.priceType2,
      isFeatured: isFeatured ?? this.isFeatured,
      images: images ?? this.images,
      video: clearVideo ? null : (video ?? this.video),
      agreeToTerms: agreeToTerms ?? this.agreeToTerms,
      locationLat: locationLat ?? this.locationLat,
      locationLong: locationLong ?? this.locationLong,
    );
  }
}
