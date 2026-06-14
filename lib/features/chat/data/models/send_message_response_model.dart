import 'package:json_annotation/json_annotation.dart';
import 'package:taskora/features/chat/data/models/chat_common_models.dart';

part 'send_message_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class SendChatMessageResponseModel {
  final bool? success;
  final String? message;
  final ChatMessage? data;

  SendChatMessageResponseModel({this.success, this.message, this.data});

  factory SendChatMessageResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SendChatMessageResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SendChatMessageResponseModelToJson(this);
}
