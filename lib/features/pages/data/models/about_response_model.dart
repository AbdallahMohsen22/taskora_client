import 'package:json_annotation/json_annotation.dart';

part 'about_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class AboutResponseModel {

  AboutResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory AboutResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AboutResponseModelFromJson(json);
  final bool? success;
  final String? message;
  final AboutData? data;

  Map<String, dynamic> toJson() => _$AboutResponseModelToJson(this);
}

@JsonSerializable()
class AboutData {

  AboutData({
    this.id,
    this.descriptionAr,
    this.descriptionEn,
  });

  factory AboutData.fromJson(Map<String, dynamic> json) =>
      _$AboutDataFromJson(json);
  final int? id;

  @JsonKey(name: 'description_ar')
  final String? descriptionAr;

  @JsonKey(name: 'description_en')
  final String? descriptionEn;

  Map<String, dynamic> toJson() => _$AboutDataToJson(this);
}
