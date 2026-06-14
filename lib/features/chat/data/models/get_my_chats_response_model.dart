import 'package:json_annotation/json_annotation.dart';
import 'package:taskora/features/chat/data/models/chat_common_models.dart';

part 'get_my_chats_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetMyChatsResponseModel {
  final bool? success;
  final String? message;
  final List<ChatSummary>? data;

  GetMyChatsResponseModel({this.success, this.message, this.data});

  factory GetMyChatsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetMyChatsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetMyChatsResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ChatSummary {
  final int? id;

  @JsonKey(name: 'other_user')
  final ChatUser? otherUser;

  final ChatProduct? product;

  @JsonKey(name: 'last_message')
  final ChatMessage? lastMessage;

  @JsonKey(name: 'unread_count')
  final int? unreadCount;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  ChatSummary({
    this.id,
    this.otherUser,
    this.product,
    this.lastMessage,
    this.unreadCount,
    this.updatedAt,
  });

  factory ChatSummary.fromJson(Map<String, dynamic> json) =>
      _$ChatSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$ChatSummaryToJson(this);
}
