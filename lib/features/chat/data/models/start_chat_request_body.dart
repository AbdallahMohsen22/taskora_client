import 'package:json_annotation/json_annotation.dart';

part 'start_chat_request_body.g.dart';

@JsonSerializable()
class StartChatRequestBody {
  @JsonKey(name: 'receiver_id')
  final int receiverId;
  @JsonKey(name: 'product_id')
  final int productId;

  StartChatRequestBody({required this.receiverId, required this.productId});

  factory StartChatRequestBody.fromJson(Map<String, dynamic> json) =>
      _$StartChatRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$StartChatRequestBodyToJson(this);
}
