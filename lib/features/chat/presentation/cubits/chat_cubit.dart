import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/features/chat/data/models/chat_common_models.dart';
import 'package:taskora/features/chat/data/models/start_chat_response_model.dart';
import 'package:taskora/features/chat/data/repositories/chat_repository.dart';
import 'package:taskora/features/chat/presentation/cubits/chat_state.dart';

@injectable
class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(const ChatInitial());

  final ChatRepository _chatRepository = di<ChatRepository>();
  Timer? _pollingTimer;
  int? _activeChatId;

  Future<void> initializeChat(
    int receiverId,
    int productId, {
    int? existingChatId,
    ChatRoomModel? existingRoom,
  }) async {
    emit(const ChatLoading());
    try {
      if (existingChatId != null) {
        // Already have the chat ID — skip the POST and load messages directly
        _activeChatId = existingChatId;
        final room = existingRoom ??
            ChatRoomModel(
              id: existingChatId,
              userOneId: receiverId,
              userTwoId: null,
            );
        await loadMessages(existingChatId, chatRoom: room);
      } else {
        final response = await _chatRepository.startPrivateChat(receiverId, productId);
        final chatRoom = response.data;
        if (chatRoom == null || chatRoom.id == null) {
          emit(const ChatError(message: 'Failed to initialize chat room'));
          return;
        }
        _activeChatId = chatRoom.id;
        await loadMessages(chatRoom.id!, chatRoom: chatRoom);
      }
      // Start periodic polling for new messages (every 5 seconds)
      _startPolling();
    } catch (e) {
      emit(ChatError(message: e.toString()));
    }
  }

  Future<void> loadMessages(int chatId, {ChatRoomModel? chatRoom, bool isPolling = false}) async {
    try {
      final response = await _chatRepository.getChatMessages(chatId);
      final messages = response.data?.data ?? [];

      // Mark messages as read
      try {
        await _chatRepository.readMessages(chatId);
      } catch (_) {
        // Silently fail if read status API fails
      }

      final currentRoom = chatRoom ?? (state is ChatSuccess ? (state as ChatSuccess).chatRoom : null);
      if (currentRoom != null) {
        emit(ChatSuccess(
          chatRoom: currentRoom,
          messages: messages,
        ));
      }
    } catch (e) {
      if (!isPolling) {
        emit(ChatError(message: e.toString()));
      }
    }
  }

  Future<void> sendMessage(String messageText) async {
    final currentState = state;
    if (currentState is! ChatSuccess) return;

    final chatRoom = currentState.chatRoom;
    final chatId = chatRoom.id;
    if (chatId == null) return;

    // Set sending flag
    emit(currentState.copyWith(isSending: true));

    try {
      final response = await _chatRepository.sendChatMessage(chatId, messageText);
      final sentMessage = response.data;

      if (sentMessage != null) {
        // Add message locally and emit success
        final updatedMessages = List<ChatMessage>.from(currentState.messages)..add(sentMessage);
        emit(ChatSuccess(
          chatRoom: chatRoom,
          messages: updatedMessages,
          isSending: false,
        ));
      } else {
        emit(currentState.copyWith(
          isSending: false,
          error: 'Failed to send message',
        ));
      }
    } catch (e) {
      emit(currentState.copyWith(
        isSending: false,
        error: e.toString(),
      ));
    }
  }

  void _startPolling() {
    _pollingTimer?.cancel();
    _pollingTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_activeChatId != null && state is ChatSuccess && !(state as ChatSuccess).isSending) {
        loadMessages(_activeChatId!, isPolling: true);
      }
    });
  }

  void stopPolling() {
    _pollingTimer?.cancel();
    _pollingTimer = null;
  }

  @override
  Future<void> close() {
    stopPolling();
    return super.close();
  }
}
