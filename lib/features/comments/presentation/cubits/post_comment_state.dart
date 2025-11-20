import 'package:taskora/features/comments/data/models/post_comment_response_model.dart';

sealed class PostCommentState {
  const PostCommentState();
}

class PostCommentInitial extends PostCommentState {
  const PostCommentInitial();
}

class PostCommentLoading extends PostCommentState {
  const PostCommentLoading();
}

class PostCommentSuccess extends PostCommentState {
  const PostCommentSuccess({required this.response});

  final PostCommentResponseModel response;
}

class PostCommentError extends PostCommentState {
  const PostCommentError({required this.message});

  final String message;
}
