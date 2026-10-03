import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/shared/enums.dart';

class AuctionFormDataCubit extends Cubit<AuctionFormData> {
  AuctionFormDataCubit() : super(AuctionFormData());

  static AuctionFormDataCubit get(BuildContext context) =>
      BlocProvider.of<AuctionFormDataCubit>(context);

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
    String? price,
    double? locationLat,
    double? locationLong,
    String? date,
    String? startTime,
    String? endDate,
    String? endTime,
    String? minimumIncrease,
    List<File>? images,
    File? video,
    bool? agreeToTerms,
    // Vehicle-specific fields (Cars category)
    String? mileage,
    String? fuelType,
    String? transmission,
  }) {
    final current = state;
    emit(
      current.copyWith(
        price: price ?? current.price,
        locationLat: locationLat ?? current.locationLat,
        locationLong: locationLong ?? current.locationLong,
        date: date ?? current.date,
        startTime: startTime ?? current.startTime,
        endDate: endDate ?? current.endDate,
        endTime: endTime ?? current.endTime,
        minimumIncrease: minimumIncrease ?? current.minimumIncrease,
        images: images ?? current.images,
        video: video ?? current.video,
        agreeToTerms: agreeToTerms ?? current.agreeToTerms,
        mileage: mileage ?? current.mileage,
        fuelType: fuelType ?? current.fuelType,
        transmission: transmission ?? current.transmission,
      ),
    );
  }

  void reset() {
    emit(AuctionFormData());
  }
}

class AuctionFormData {
  AuctionFormData({
    this.categoryId,
    this.title,
    this.shortDescription,
    this.description,
    this.status,
    this.price,
    this.locationLat,
    this.locationLong,
    this.date,
    this.startTime,
    this.endDate,
    this.endTime,
    this.minimumIncrease,
    this.images = const [],
    this.video,
    this.agreeToTerms = false,
    // Vehicle-specific fields (Cars category id=4)
    this.mileage,
    this.fuelType,
    this.transmission,
  });
  // Step 1 data
  final int? categoryId;
  final String? title;
  final String? shortDescription;
  final String? description;
  final ListingStatus? status;

  // Step 2 data
  final String? price;
  final double? locationLat;
  final double? locationLong;
  final String? date; // Format: YYYY-MM-DD
  final String? startTime; // Format: HH:mm
  final String? endDate; // Format: YYYY-MM-DD
  final String? endTime; // Format: HH:mm
  final String? minimumIncrease;
  final List<File> images;
  final File? video;
  final bool agreeToTerms;

  // Vehicle-specific fields (only for Cars category id=4)
  final String? mileage;
  final String? fuelType;
  final String? transmission;

  AuctionFormData copyWith({
    int? categoryId,
    String? title,
    String? shortDescription,
    String? description,
    ListingStatus? status,
    String? price,
    double? locationLat,
    double? locationLong,
    String? date,
    String? startTime,
    String? endDate,
    String? endTime,
    String? minimumIncrease,
    List<File>? images,
    File? video,
    bool? agreeToTerms,
    String? mileage,
    String? fuelType,
    String? transmission,
  }) {
    return AuctionFormData(
      categoryId: categoryId ?? this.categoryId,
      title: title ?? this.title,
      shortDescription: shortDescription ?? this.shortDescription,
      description: description ?? this.description,
      status: status ?? this.status,
      price: price ?? this.price,
      locationLat: locationLat ?? this.locationLat,
      locationLong: locationLong ?? this.locationLong,
      date: date ?? this.date,
      startTime: startTime ?? this.startTime,
      endDate: endDate ?? this.endDate,
      endTime: endTime ?? this.endTime,
      minimumIncrease: minimumIncrease ?? this.minimumIncrease,
      images: images ?? this.images,
      video: video ?? this.video,
      agreeToTerms: agreeToTerms ?? this.agreeToTerms,
      mileage: mileage ?? this.mileage,
      fuelType: fuelType ?? this.fuelType,
      transmission: transmission ?? this.transmission,
    );
  }
}
