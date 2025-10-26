import 'package:json_annotation/json_annotation.dart';

part 'subscripe_packages_request_body.g.dart';

@JsonSerializable(explicitToJson: true)
class SubscripePackagesRequestBody {
  @JsonKey(name: 'package_id')
  final int packageId;

  /// Map<serviceId, Map<executionIndex, SubscriptionDate>>
  /// This will be converted to dates[serviceId][executionIndex][date/time] format
  final Map<String, Map<String, SubscriptionDate>> dates;

  @JsonKey(name: 'discount_value')
  final double? discountValue;

  @JsonKey(name: 'payment_method')
  final String paymentMethod;

  SubscripePackagesRequestBody({
    required this.packageId,
    required this.dates,
    this.discountValue,
    required this.paymentMethod,
  });

  factory SubscripePackagesRequestBody.fromJson(Map<String, dynamic> json) =>
      _$SubscripePackagesRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$SubscripePackagesRequestBodyToJson(this);
}

@JsonSerializable()
class SubscriptionDate {
  final String date;
  final String time;

  SubscriptionDate({
    required this.date,
    required this.time,
  });

  factory SubscriptionDate.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionDateFromJson(json);

  Map<String, dynamic> toJson() => _$SubscriptionDateToJson(this);
}
