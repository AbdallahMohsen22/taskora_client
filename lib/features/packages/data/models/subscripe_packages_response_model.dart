import 'package:json_annotation/json_annotation.dart';

part 'subscripe_packages_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class SubscripePackagesResponseModel {

  SubscripePackagesResponseModel({
    required this.success,
    required this.message,
    this.data,
  });

  factory SubscripePackagesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SubscripePackagesResponseModelFromJson(json);
  final bool success;
  final String message;
  final SubscripePackagesData? data;

  Map<String, dynamic> toJson() => _$SubscripePackagesResponseModelToJson(this);
}

@JsonSerializable()
class SubscripePackagesData {

  SubscripePackagesData({
    required this.paymentUrl,
  });

  factory SubscripePackagesData.fromJson(Map<String, dynamic> json) =>
      _$SubscripePackagesDataFromJson(json);
  @JsonKey(name: 'payment_url')
  final String paymentUrl;

  Map<String, dynamic> toJson() => _$SubscripePackagesDataToJson(this);
}
