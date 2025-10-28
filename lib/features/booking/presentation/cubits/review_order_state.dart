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
  final String message;
  const ReviewOrderSuccess(this.message);
}

class ReviewOrderError extends ReviewOrderState {
  final String message;
  const ReviewOrderError(this.message);
}
