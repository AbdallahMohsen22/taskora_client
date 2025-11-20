import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/features/comments/data/models/get_comments_response_model.dart';
import 'package:taskora/features/comments/data/models/post_comment_request_body.dart';
import 'package:taskora/features/comments/data/models/post_comment_response_model.dart';
import 'package:taskora/features/comments/data/models/review_request_body.dart';
import 'package:taskora/features/comments/data/models/review_response_model.dart';

class CommentsRepository {
  const CommentsRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<GetCommentsResponseModel> getProductComments(int productId) {
    return _apiClient.allProductComments(productId);
  }

  Future<PostCommentResponseModel> addComment(
    PostCommentRequestBody body,
  ) {
    return _apiClient.postComment(body);
  }

  Future<ReviewResponseModel> submitReview(
    int productId,
    ReviewRequestBody body,
  ) {
    return _apiClient.postReview(productId, body);
  }
}

