// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscripe_packages_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscripePackagesResponseModel _$SubscripePackagesResponseModelFromJson(
        Map<String, dynamic> json) =>
    SubscripePackagesResponseModel(
      success: json['success'] as bool,
      message: json['message'] as String,
      data: json['data'] == null
          ? null
          : SubscripePackagesData.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SubscripePackagesResponseModelToJson(
        SubscripePackagesResponseModel instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };

SubscripePackagesData _$SubscripePackagesDataFromJson(
        Map<String, dynamic> json) =>
    SubscripePackagesData(
      paymentUrl: json['payment_url'] as String,
    );

Map<String, dynamic> _$SubscripePackagesDataToJson(
        SubscripePackagesData instance) =>
    <String, dynamic>{
      'payment_url': instance.paymentUrl,
    };
