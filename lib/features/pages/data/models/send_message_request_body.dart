import 'package:json_annotation/json_annotation.dart';

part 'send_message_request_body.g.dart';

@JsonSerializable()
class SendMessageRequestBody {

  SendMessageRequestBody({
    required this.name,
    required this.phone,
    required this.title,
    required this.description,
  });

  factory SendMessageRequestBody.fromJson(Map<String, dynamic> json) =>
      _$SendMessageRequestBodyFromJson(json);
  final String name;
  final String phone;
  final String title;
  final String description;

  Map<String, dynamic> toJson() => _$SendMessageRequestBodyToJson(this);
}
