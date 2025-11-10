abstract class ReviewOrderState {
  const ReviewOrderState();
}

class ReviewOrderInitial extends ReviewOrderState {
  const ReviewOrderInitial();
}

class ReviewOrderLoading extends ReviewOrderState {
  const ReviewOrderLoading();
}

class ReviewOrderSuccess extends ReviewOrderState {
  const ReviewOrderSuccess(this.message);
  final String message;
}

class ReviewOrderError extends ReviewOrderState {
  const ReviewOrderError(this.message);
  final String message;
}
