import 'package:taskora/features/chat/data/models/chat_common_models.dart';
import 'package:taskora/features/chat/data/models/start_chat_response_model.dart';

sealed class ChatState {
  const ChatState();
}

class ChatInitial extends ChatState {
  const ChatInitial();
}

class ChatLoading extends ChatState {
  const ChatLoading();
}

class ChatSuccess extends ChatState {
  final ChatRoomModel chatRoom;
  final List<ChatMessage> messages;
  final bool isSending;
  final String? error;

  const ChatSuccess({
    required this.chatRoom,
    required this.messages,
    this.isSending = false,
    this.error,
  });

  ChatSuccess copyWith({
    ChatRoomModel? chatRoom,
    List<ChatMessage>? messages,
    bool? isSending,
    String? error,
  }) {
    return ChatSuccess(
      chatRoom: chatRoom ?? this.chatRoom,
      messages: messages ?? this.messages,
      isSending: isSending ?? this.isSending,
      error: error ?? this.error,
    );
  }
}

class ChatError extends ChatState {
  final String message;

  const ChatError({required this.message});
}
