import 'package:json_annotation/json_annotation.dart';

part 'subscripe_packages_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class SubscripePackagesResponseModel {
  final bool success;
  final String message;
  final SubscripePackagesData? data;

  SubscripePackagesResponseModel({
    required this.success,
    required this.message,
    this.data,
  });

  factory SubscripePackagesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SubscripePackagesResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SubscripePackagesResponseModelToJson(this);
}

@JsonSerializable()
class SubscripePackagesData {
  @JsonKey(name: 'payment_url')
  final String paymentUrl;

  SubscripePackagesData({
    required this.paymentUrl,
  });

  factory SubscripePackagesData.fromJson(Map<String, dynamic> json) =>
      _$SubscripePackagesDataFromJson(json);

  Map<String, dynamic> toJson() => _$SubscripePackagesDataToJson(this);
}
