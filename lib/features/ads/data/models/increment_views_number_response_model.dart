import 'package:json_annotation/json_annotation.dart';

part 'increment_views_number_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class IncrementViewsNumberResponseModel {
  final bool? success;
  final String? message;
  final ViewsData? data;

  IncrementViewsNumberResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory IncrementViewsNumberResponseModel.fromJson(
      Map<String, dynamic> json) =>
      _$IncrementViewsNumberResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$IncrementViewsNumberResponseModelToJson(this);
}

@JsonSerializable()
class ViewsData {
  @JsonKey(name: "views_number")
  final int? viewsNumber;

  ViewsData({this.viewsNumber});

  factory ViewsData.fromJson(Map<String, dynamic> json) =>
      _$ViewsDataFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ViewsDataToJson(this);
}
