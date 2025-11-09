import 'package:json_annotation/json_annotation.dart';

part 'send_message_request_body.g.dart';

@JsonSerializable()
class SendMessageRequestBody {
  final String name;
  final String phone;
  final String title;
  final String description;

  SendMessageRequestBody({
    required this.name,
    required this.phone,
    required this.title,
    required this.description,
  });

  factory SendMessageRequestBody.fromJson(Map<String, dynamic> json) =>
      _$SendMessageRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$SendMessageRequestBodyToJson(this);
}
