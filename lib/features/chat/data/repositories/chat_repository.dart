import 'package:injectable/injectable.dart';
import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/chat/data/models/start_chat_response_model.dart';
import 'package:taskora/features/chat/data/models/start_chat_request_body.dart';
import 'package:taskora/features/chat/data/models/get_messages_response_model.dart';
import 'package:taskora/features/chat/data/models/send_message_response_model.dart';
import 'package:taskora/features/chat/data/models/send_message_request_body.dart';
import 'package:taskora/features/chat/data/models/get_my_chats_response_model.dart';

@injectable
class ChatRepository {
  final ApiClient _apiClient;

  const ChatRepository(this._apiClient);

  Future<StartChatResponseModel> startPrivateChat(int receiverId, int productId) {
    return _apiClient.startPrivateChat(
      StartChatRequestBody(receiverId: receiverId, productId: productId),
    );
  }

  Future<GetMessagesResponseModel> getChatMessages(int chatId, {int? page}) {
    return _apiClient.getChatMessages(chatId, page);
  }

  Future<SendChatMessageResponseModel> sendChatMessage(int chatId, String message) {
    return _apiClient.sendChatMessage(
      chatId,
      SendChatMessageRequestBody(message: message),
    );
  }

  Future<dynamic> readMessages(int chatId) {
    return _apiClient.readMessages(chatId);
  }

  Future<GetMyChatsResponseModel> getMyChats() {
    return _apiClient.getMyChats();
  }
}
