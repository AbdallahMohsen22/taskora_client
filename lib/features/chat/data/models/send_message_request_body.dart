import 'package:json_annotation/json_annotation.dart';

part 'send_message_request_body.g.dart';

@JsonSerializable()
class SendChatMessageRequestBody {
  final String message;

  SendChatMessageRequestBody({required this.message});

  factory SendChatMessageRequestBody.fromJson(Map<String, dynamic> json) =>
      _$SendChatMessageRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$SendChatMessageRequestBodyToJson(this);
}
