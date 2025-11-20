import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/features/comments/data/models/post_comment_request_body.dart';
import 'package:taskora/features/comments/data/repositories/comments_repository.dart';
import 'package:taskora/features/comments/presentation/cubits/post_comment_state.dart';

class PostCommentCubit extends Cubit<PostCommentState> {
  PostCommentCubit() : super(const PostCommentInitial());

  final CommentsRepository _commentsRepository = di<CommentsRepository>();

  Future<void> submit({
    required int productId,
    required String comment,
  }) async {
    emit(const PostCommentLoading());

    try {
      final body = PostCommentRequestBody(
        productId: productId.toString(),
        comment: comment,
      );

      final response = await _commentsRepository.addComment(body);
      emit(PostCommentSuccess(response: response));
    } on DioException catch (error) {
      emit(PostCommentError(message: _extractErrorMessage(error)));
    } catch (error) {
      emit(PostCommentError(message: error.toString()));
    }
  }

  void reset() {
    emit(const PostCommentInitial());
  }

  String _extractErrorMessage(DioException error) {
    final response = error.response;
    final data = response?.data;

    if (data is Map<String, dynamic>) {
      final errors = data['errors'];
      if (errors is Map<String, dynamic>) {
        final values = errors.values
            .expand(
              (value) => value is List ? value : [value],
            )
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
