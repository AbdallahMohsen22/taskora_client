import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/features/comments/data/models/review_request_body.dart';
import 'package:taskora/features/comments/data/repositories/comments_repository.dart';
import 'package:taskora/features/comments/presentation/cubits/post_review_state.dart';

class PostReviewCubit extends Cubit<PostReviewState> {
  PostReviewCubit() : super(const PostReviewInitial());

  final CommentsRepository _commentsRepository = di<CommentsRepository>();

  Future<void> submit({
    required int productId,
    required int rating,
    required String review,
  }) async {
    emit(const PostReviewLoading());

    try {
      final body = ReviewRequestBody(
        rating: rating,
        review: review,
      );

      final response = await _commentsRepository.submitReview(
        productId,
        body,
      );
      emit(PostReviewSuccess(response: response));
    } on DioException catch (error) {
      emit(PostReviewError(message: _extractErrorMessage(error)));
    } catch (error) {
      emit(PostReviewError(message: error.toString()));
    }
  }

  void reset() {
    emit(const PostReviewInitial());
  }

  String _extractErrorMessage(DioException error) {
    final response = error.response;
    final data = response?.data;

    if (data is Map<String, dynamic>) {
      final errors = data['errors'];
      if (errors is Map<String, dynamic>) {
        final values = errors.values
            .expand((item) => item is List ? item : [item])
            .whereType<String>()
            .toList();

        if (values.isNotEmpty) return values.join('\n');
      }

      if (data['message'] != null) {
        return data['message'].toString();
      }
    }

    if (data is String) {
      return data;
    }

    return error.message ?? 'An unexpected error occurred';
  }
}

