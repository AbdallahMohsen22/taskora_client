import 'package:json_annotation/json_annotation.dart';

part 'subscripe_packages_request_body.g.dart';

@JsonSerializable(explicitToJson: true)
class SubscripePackagesRequestBody {

  SubscripePackagesRequestBody({
    required this.packageId,
    required this.dates,
    required this.paymentMethod, this.discountValue,
  });

  factory SubscripePackagesRequestBody.fromJson(Map<String, dynamic> json) =>
      _$SubscripePackagesRequestBodyFromJson(json);
  @JsonKey(name: 'package_id')
  final int packageId;

  /// Map<serviceId, Map<executionIndex, SubscriptionDate>>
  /// This will be converted to dates[serviceId][executionIndex][date/time] format
  final Map<String, Map<String, SubscriptionDate>> dates;

  @JsonKey(name: 'discount_value')
  final double? discountValue;

  @JsonKey(name: 'payment_method')
  final String paymentMethod;

  Map<String, dynamic> toJson() => _$SubscripePackagesRequestBodyToJson(this);
}

@JsonSerializable()
class SubscriptionDate {

  SubscriptionDate({
    required this.date,
    required this.time,
  });

  factory SubscriptionDate.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionDateFromJson(json);
  final String date;
  final String time;

  Map<String, dynamic> toJson() => _$SubscriptionDateToJson(this);
}
