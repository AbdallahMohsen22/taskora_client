import 'package:json_annotation/json_annotation.dart';

part 'faq_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class FaqResponseModel {

  FaqResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory FaqResponseModel.fromJson(Map<String, dynamic> json) =>
      _$FaqResponseModelFromJson(json);
  final bool? success;
  final String? message;
  final List<FaqData>? data;

  Map<String, dynamic> toJson() => _$FaqResponseModelToJson(this);
}

@JsonSerializable()
class FaqData {

  FaqData({
    this.id,
    this.questionAr,
    this.questionEn,
    this.answerAr,
    this.answerEn,
    this.createdAt,
    this.updatedAt,
  });

  factory FaqData.fromJson(Map<String, dynamic> json) =>
      _$FaqDataFromJson(json);
  final int? id;

  @JsonKey(name: 'question_ar')
  final String? questionAr;

  @JsonKey(name: 'question_en')
  final String? questionEn;

  @JsonKey(name: 'answer_ar')
  final String? answerAr;

  @JsonKey(name: 'answer_en')
  final String? answerEn;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  Map<String, dynamic> toJson() => _$FaqDataToJson(this);
}
