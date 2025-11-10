import 'package:json_annotation/json_annotation.dart';

part 'create_advertisement_response_model.g.dart';

@JsonSerializable()
class CreateAdvertisementResponseModel {

  CreateAdvertisementResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory CreateAdvertisementResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$CreateAdvertisementResponseModelFromJson(json);
  final bool? success;
  final String? message;
  final dynamic data;

  Map<String, dynamic> toJson() =>
      _$CreateAdvertisementResponseModelToJson(this);
}
