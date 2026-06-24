import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/shared/widgets/custom_form_field.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/auctions/presentation/widgets/auction_comment_item.dart';
import 'package:taskora/features/comments/data/models/get_comments_response_model.dart';
import 'package:taskora/features/comments/presentation/cubits/comments_cubit.dart';
import 'package:taskora/features/comments/presentation/cubits/comments_state.dart';
import 'package:taskora/features/comments/presentation/cubits/post_comment_cubit.dart';
import 'package:taskora/features/comments/presentation/cubits/post_comment_state.dart';

class AuctionsCommentsSection extends StatefulWidget {
  const AuctionsCommentsSection({
    required this.productId,
    super.key,
  });

  final int productId;

  @override
  State<AuctionsCommentsSection> createState() =>
      _AuctionsCommentsSectionState();
}

class _AuctionsCommentsSectionState extends State<AuctionsCommentsSection> {
  late final TextEditingController _commentController;
  String _currentComment = '';

  @override
  void initState() {
    super.initState();
    _commentController = TextEditingController();
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PostCommentCubit, PostCommentState>(
      listener: (context, state) {
        if (state is PostCommentSuccess) {
          _commentController.clear();
          setState(() {
            _currentComment = '';
          });
          FocusScope.of(context).unfocus();
          context.read<CommentsCubit>().refresh(widget.productId);
          context.scaffoldMessenger.showSnackBar(
            SnackBar(content: Text(context.tr.operation_done_successfully)),
          );
          context.read<PostCommentCubit>().reset();
        } else if (state is PostCommentError) {
          context.scaffoldMessenger.showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr.comments,
            style: CustomTextStyle.kTextStyleF18.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.primaryBlue,
            ),
          ),
          /*hGap15,
          Text(
            context.tr.most_prominent_comments,
            style: CustomTextStyle.kTextStyleF12.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),*/
          hGap15,
          BlocBuilder<CommentsCubit, CommentsState>(
            builder: (context, state) {
              if (state is CommentsLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is CommentsError) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      state.message,
                      style: CustomTextStyle.kTextStyleF14.copyWith(
                        color: AppColors.error,
                      ),
                    ),
                    TextButton(
                      onPressed: () => context.read<CommentsCubit>().refresh(
                        widget.productId,
                      ),
                      child: const Text('Retry'),
                    ),
                  ],
                );
              }

              if (state is CommentsEmpty) {
                return Text(
                  context.tr.No_results_found,
                  style: CustomTextStyle.kTextStyleF14,
                );
              }

              if (state is CommentsSuccess) {
                final allComments = state.comments;
                final displayedComments = allComments.take(3).toList();
                final hasMoreComments = allComments.length > 3;

                return Column(
                  children: [
                    ...displayedComments
                        .map(
                          (comment) => AuctionCommentItem(comment: comment),
                        )
                        .toList(),
                    if (hasMoreComments)
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: AppColors.white,
                          foregroundColor: AppColors.primaryBlue,
                          side: const BorderSide(color: AppColors.primaryBlue),
                        ),
                        onPressed: () => _showAllCommentsDialog(
                          context,
                          allComments,
                        ),
                        child: Text(context.tr.show_all),
                      ),
                  ],
                );
              }

              return const SizedBox.shrink();
            },
          ),
          hGap10,
          hGap20,
          CustomFormField(
            controller: _commentController,
            hint: context.tr.comment,
            stream: const Stream.empty(),
            //maxLines: 4,
            onChanged: (value) {
              setState(() {
                _currentComment = value;
              });
            },
            trailingButton: SizedBox(
              width: 50.w,
              height: 52.h,
              child: Center(
                child: BlocBuilder<PostCommentCubit, PostCommentState>(
                  builder: (context, state) {
                    final isLoading = state is PostCommentLoading;
                    final canSubmit =
                        _currentComment.trim().isNotEmpty && !isLoading;

                    return IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      onPressed: canSubmit
                          ? () => _submitComment(context)
                          : null,
                      icon: isLoading
                          ? SizedBox(
                              width: 14.w,
                              height: 14.w,
                              child: const CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.primaryBlue,
                              ),
                            )
                          : Transform.flip(
                              flipX:
                                  Directionality.of(context) ==
                                  TextDirection.rtl,
                              child: Icon(
                                Icons.send,
                                color: canSubmit
                                    ? AppColors.primaryBlue
                                    : AppColors.grey.shade400,
                                size: 20.sp,
                              ),
                            ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _submitComment(BuildContext context) {
    final text = _currentComment.trim();
    if (text.isEmpty) return;

    context.read<PostCommentCubit>().submit(
      productId: widget.productId,
      comment: text,
    );
  }

  void _showAllCommentsDialog(
    BuildContext context,
    List<CommentItem> comments,
  ) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.8,
          ),
          padding: EdgeInsets.all(16.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    context.tr.comments,
                    style: CustomTextStyle.kTextStyleF18.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryBlue,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              hGap15,
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: comments.length,
                  itemBuilder: (context, index) {
                    final comment = comments[index];
                    return AuctionCommentItem(comment: comment);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
