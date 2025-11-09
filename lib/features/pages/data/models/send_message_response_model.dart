import 'package:json_annotation/json_annotation.dart';

part 'send_message_response_model.g.dart';

@JsonSerializable()
class SendMessageResponseModel {
  final bool success;
  final String message;
  final dynamic data;

  SendMessageResponseModel({
    required this.success,
    required this.message,
    this.data,
  });

  factory SendMessageResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SendMessageResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SendMessageResponseModelToJson(this);
}
