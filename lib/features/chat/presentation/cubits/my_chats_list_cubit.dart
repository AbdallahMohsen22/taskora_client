import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/features/chat/data/repositories/chat_repository.dart';
import 'package:taskora/features/chat/presentation/cubits/my_chats_state.dart';

@injectable
class MyChatsListCubit extends Cubit<MyChatsState> {
  MyChatsListCubit() : super(const MyChatsInitial());

  final ChatRepository _chatRepository = di<ChatRepository>();

  Future<void> loadMyChats() async {
    emit(const MyChatsLoading());
    try {
      final response = await _chatRepository.getMyChats();
      final chats = response.data ?? [];
      emit(MyChatsLoaded(chats));
    } catch (e) {
      emit(MyChatsError(e.toString()));
    }
  }

  Future<void> refresh() => loadMyChats();
}
