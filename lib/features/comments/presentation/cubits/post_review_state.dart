import 'package:taskora/features/comments/data/models/review_response_model.dart';

sealed class PostReviewState {
  const PostReviewState();
}

class PostReviewInitial extends PostReviewState {
  const PostReviewInitial();
}

class PostReviewLoading extends PostReviewState {
  const PostReviewLoading();
}

class PostReviewSuccess extends PostReviewState {
  const PostReviewSuccess({required this.response});

  final ReviewResponseModel response;
}

class PostReviewError extends PostReviewState {
  const PostReviewError({required this.message});

  final String message;
}

