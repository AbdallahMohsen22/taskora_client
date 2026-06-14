import 'package:taskora/features/chat/data/models/get_my_chats_response_model.dart';

sealed class MyChatsState {
  const MyChatsState();
}

class MyChatsInitial extends MyChatsState {
  const MyChatsInitial();
}

class MyChatsLoading extends MyChatsState {
  const MyChatsLoading();
}

class MyChatsLoaded extends MyChatsState {
  final List<ChatSummary> chats;
  const MyChatsLoaded(this.chats);
}

class MyChatsError extends MyChatsState {
  final String message;
  const MyChatsError(this.message);
}
