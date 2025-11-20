import 'package:taskora/features/comments/data/models/get_comments_response_model.dart';

sealed class CommentsState {
  const CommentsState();
}

class CommentsInitial extends CommentsState {
  const CommentsInitial();
}

class CommentsLoading extends CommentsState {
  const CommentsLoading();
}

class CommentsSuccess extends CommentsState {
  const CommentsSuccess({required this.comments});

  final List<CommentItem> comments;
}

class CommentsEmpty extends CommentsState {
  const CommentsEmpty();
}

class CommentsError extends CommentsState {
  const CommentsError({required this.message});

  final String message;
}

