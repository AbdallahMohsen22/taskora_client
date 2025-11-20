import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/features/comments/data/repositories/comments_repository.dart';
import 'package:taskora/features/comments/presentation/cubits/comments_state.dart';

class CommentsCubit extends Cubit<CommentsState> {
  CommentsCubit() : super(const CommentsInitial());

  final CommentsRepository _commentsRepository = di<CommentsRepository>();

  int? _currentProductId;

  Future<void> loadComments(
    int productId, {
    bool forceRefresh = false,
  }) async {
    if (!forceRefresh &&
        _currentProductId == productId &&
        state is CommentsSuccess) {
      return;
    }

    _currentProductId = productId;
    emit(const CommentsLoading());

    try {
      final response = await _commentsRepository.getProductComments(productId);
      final comments = response.data ?? [];

      if (comments.isEmpty) {
        emit(const CommentsEmpty());
      } else {
        emit(CommentsSuccess(comments: comments));
      }
    } catch (error) {
      emit(CommentsError(message: error.toString()));
    }
  }

  Future<void> refresh(int productId) async {
    await loadComments(productId, forceRefresh: true);
  }
}
