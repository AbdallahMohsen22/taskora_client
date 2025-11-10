import 'package:json_annotation/json_annotation.dart';

part 'send_message_response_model.g.dart';

@JsonSerializable()
class SendMessageResponseModel {

  SendMessageResponseModel({
    required this.success,
    required this.message,
    this.data,
  });

  factory SendMessageResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SendMessageResponseModelFromJson(json);
  final bool success;
  final String message;
  final dynamic data;

  Map<String, dynamic> toJson() => _$SendMessageResponseModelToJson(this);
}
