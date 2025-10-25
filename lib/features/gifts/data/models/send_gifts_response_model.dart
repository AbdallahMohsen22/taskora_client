import 'package:json_annotation/json_annotation.dart';

part 'send_gifts_response_model.g.dart';

@JsonSerializable()
class SendGiftsResponseModel {
  final bool success;
  final String message;
  final dynamic data;

  SendGiftsResponseModel({
    required this.success,
    required this.message,
    this.data,
  });

  factory SendGiftsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SendGiftsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SendGiftsResponseModelToJson(this);
}
