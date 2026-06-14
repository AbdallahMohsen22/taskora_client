import 'package:json_annotation/json_annotation.dart';

part 'chat_common_models.g.dart';

@JsonSerializable()
class ChatUser {
  final int? id;
  @JsonKey(name: 'first_name')
  final String? firstName;
  @JsonKey(name: 'last_name')
  final String? lastName;
  final String? avatar;

  ChatUser({this.id, this.firstName, this.lastName, this.avatar});

  factory ChatUser.fromJson(Map<String, dynamic> json) => _$ChatUserFromJson(json);
  Map<String, dynamic> toJson() => _$ChatUserToJson(this);

  String get fullName {
    final first = firstName?.trim() ?? '';
    final last = lastName?.trim() ?? '';
    if (first.isEmpty && last.isEmpty) return '';
    return '$first $last'.trim();
  }
}

@JsonSerializable()
class ChatProduct {
  final int? id;
  final String? title;

  ChatProduct({this.id, this.title});

  factory ChatProduct.fromJson(Map<String, dynamic> json) => _$ChatProductFromJson(json);
  Map<String, dynamic> toJson() => _$ChatProductToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ChatMessage {
  final int? id;
  @JsonKey(name: 'chat_id')
  final int? chatId;
  @JsonKey(name: 'sender_id')
  final int? senderId;
  final String? message;
  @JsonKey(name: 'is_read')
  final dynamic isRead;
  @JsonKey(name: 'read_at')
  final String? readAt;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  final ChatUser? sender;

  ChatMessage({
    this.id,
    this.chatId,
    this.senderId,
    this.message,
    this.isRead,
    this.readAt,
    this.createdAt,
    this.updatedAt,
    this.sender,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) => _$ChatMessageFromJson(json);
  Map<String, dynamic> toJson() => _$ChatMessageToJson(this);

  bool get readStatus {
    if (isRead is bool) return isRead as bool;
    if (isRead is num) return (isRead as num) == 1;
    if (isRead is String) return isRead == '1' || isRead.toLowerCase() == 'true';
    return false;
  }
}
