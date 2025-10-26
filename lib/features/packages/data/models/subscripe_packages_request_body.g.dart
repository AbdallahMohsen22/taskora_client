// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscripe_packages_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscripePackagesRequestBody _$SubscripePackagesRequestBodyFromJson(
        Map<String, dynamic> json) =>
    SubscripePackagesRequestBody(
      packageId: (json['package_id'] as num).toInt(),
      dates: (json['dates'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(
            k,
            (e as Map<String, dynamic>).map(
              (k, e) => MapEntry(
                  k, SubscriptionDate.fromJson(e as Map<String, dynamic>)),
            )),
      ),
      discountValue: (json['discount_value'] as num?)?.toDouble(),
      paymentMethod: json['payment_method'] as String,
    );

Map<String, dynamic> _$SubscripePackagesRequestBodyToJson(
        SubscripePackagesRequestBody instance) =>
    <String, dynamic>{
      'package_id': instance.packageId,
      'dates': instance.dates
          .map((k, e) => MapEntry(k, e.map((k, e) => MapEntry(k, e.toJson())))),
      'discount_value': instance.discountValue,
      'payment_method': instance.paymentMethod,
    };

SubscriptionDate _$SubscriptionDateFromJson(Map<String, dynamic> json) =>
    SubscriptionDate(
      date: json['date'] as String,
      time: json['time'] as String,
    );

Map<String, dynamic> _$SubscriptionDateToJson(SubscriptionDate instance) =>
    <String, dynamic>{
      'date': instance.date,
      'time': instance.time,
    };
