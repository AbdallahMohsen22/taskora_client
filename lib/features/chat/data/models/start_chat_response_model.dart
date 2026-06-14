import 'package:json_annotation/json_annotation.dart';
import 'package:taskora/features/chat/data/models/chat_common_models.dart';

part 'start_chat_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class StartChatResponseModel {
  final bool? success;
  final String? message;
  final ChatRoomModel? data;

  StartChatResponseModel({this.success, this.message, this.data});

  factory StartChatResponseModel.fromJson(Map<String, dynamic> json) =>
      _$StartChatResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$StartChatResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ChatRoomModel {
  final int? id;
  @JsonKey(name: 'user_one_id')
  final dynamic userOneId;
  @JsonKey(name: 'user_two_id')
  final dynamic userTwoId;
  @JsonKey(name: 'product_id')
  final dynamic productId;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  @JsonKey(name: 'user_one')
  final ChatUser? userOne;
  @JsonKey(name: 'user_two')
  final ChatUser? userTwo;
  final ChatProduct? product;
  @JsonKey(name: 'last_message')
  final ChatMessage? lastMessage;

  ChatRoomModel({
    this.id,
    this.userOneId,
    this.userTwoId,
    this.productId,
    this.createdAt,
    this.updatedAt,
    this.userOne,
    this.userTwo,
    this.product,
    this.lastMessage,
  });

  factory ChatRoomModel.fromJson(Map<String, dynamic> json) => _$ChatRoomModelFromJson(json);
  Map<String, dynamic> toJson() => _$ChatRoomModelToJson(this);

  int? get parsedUserOneId =>
      int.tryParse(userOneId?.toString() ?? '') ?? (userOneId is int ? userOneId as int : null);

  int? get parsedUserTwoId =>
      int.tryParse(userTwoId?.toString() ?? '') ?? (userTwoId is int ? userTwoId as int : null);

  int? get parsedProductId =>
      int.tryParse(productId?.toString() ?? '') ?? (productId is int ? productId as int : null);
}
