import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/shared/models/review_model.dart';
import 'package:taskora/core/shared/widgets/custom_form_field.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/ads/presentation/widgets/rating_summary_item.dart';
import 'package:taskora/features/ads/presentation/widgets/review_item.dart';
import 'package:taskora/features/comments/data/models/get_comments_response_model.dart';
import 'package:taskora/features/comments/presentation/cubits/comments_cubit.dart';
import 'package:taskora/features/comments/presentation/cubits/comments_state.dart';
import 'package:taskora/features/comments/presentation/cubits/post_comment_cubit.dart';
import 'package:taskora/features/comments/presentation/cubits/post_comment_state.dart';
import 'package:taskora/features/comments/presentation/cubits/post_review_cubit.dart';
import 'package:taskora/features/comments/presentation/cubits/post_review_state.dart';
import 'package:taskora/features/main/home/presentation/widgets/carousel_service_widget.dart';
import 'package:taskora/generated/assets.dart';
import 'package:toastification/toastification.dart';
import 'package:taskora/features/ads/data/models/one_advertisement_details_response_model.dart';
import 'package:taskora/features/ads/presentation/cubits/ad_details_cubit.dart';

class AdDetailsRatingsSection extends StatefulWidget {
  const AdDetailsRatingsSection({
    this.productId,
    this.reviews,
    super.key,
  });

  final int? productId;
  final List<AdvertisementReview>? reviews;

  @override
  State<AdDetailsRatingsSection> createState() =>
      _AdDetailsRatingsSectionState();
}

class _AdDetailsRatingsSectionState extends State<AdDetailsRatingsSection> {
  late final TextEditingController _commentController;
  late final TextEditingController _reviewController;
  String _currentComment = '';
  String _currentReview = '';
  int _selectedRating = 0;

  @override
  void initState() {
    super.initState();
    _commentController = TextEditingController();
    _reviewController = TextEditingController();
  }

  @override
  void dispose() {
    _commentController.dispose();
    _reviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.productId == null) {
      return const SizedBox.shrink();
    }
    final productId = widget.productId!;

    return MultiBlocListener(
      listeners: [
        BlocListener<PostCommentCubit, PostCommentState>(
          listener: (context, state) {
            if (state is PostCommentSuccess) {
              _runAfterFrame(() {
                _commentController.clear();
                setState(() {
                  _currentComment = '';
                });
                FocusScope.of(context).unfocus();
                context.read<CommentsCubit>().refresh(productId);
              });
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
        ),
        BlocListener<PostReviewCubit, PostReviewState>(
          listener: (context, state) {
            if (state is PostReviewSuccess) {
              _runAfterFrame(() {
                _reviewController.clear();
                setState(() {
                  _currentReview = '';
                  _selectedRating = 0;
                });
                FocusScope.of(context).unfocus();
                // Refresh advertisement details to get updated reviews
                if (widget.productId != null) {
                  try {
                    context.read<AdDetailsCubit>().refreshAdvertisementDetails(
                      widget.productId!,
                    );
                  } catch (e) {
                    // AdDetailsCubit might not be available in this context
                    // This is okay, the parent will handle the refresh
                  }
                }
              });
              context.defaultSnackBar(
                title: context.tr.common_success,
                description:
                    state.response.message ??
                    context.tr.operation_done_successfully,
                type: ToastificationType.success,
              );
              context.read<PostReviewCubit>().reset();
            } else if (state is PostReviewError) {
              context.scaffoldMessenger.showSnackBar(
                SnackBar(content: Text(state.message)),
              );
              context.defaultSnackBar(
                title: context.tr.common_error,
                description: state.message,
                type: ToastificationType.error,
              );
            }
          },
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Comments section
          Text(
            context.tr.comments,
            style: CustomTextStyle.kTextStyleF18.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.primaryBlue,
            ),
          ),
          /*hGap15,
          Text(
            context.tr.product_rating,
            style: CustomTextStyle.kTextStyleF14.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),*/
          // hGap20,
          // const RatingSummaryItem(),
          hGap20,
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
                      onPressed: () =>
                          context.read<CommentsCubit>().refresh(productId),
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
                          (comment) => Padding(
                            padding: const EdgeInsets.only(bottom: 15),
                            child: ReviewItem(
                              review: ReviewModel(
                                name: _formatUserName(comment.user),
                                imageUrl: '',
                                reviewText: comment.comment ?? '',
                                rating: 0,
                                daysAgo: _formatDate(comment.createdAt),
                              ),
                            ),
                          ),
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
                          ? () => _handleSubmit(context, productId)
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
                                  ui.TextDirection.rtl,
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
          hGap25,

          /// Reviews section
          Text(
            context.tr.reviews,
            style: CustomTextStyle.kTextStyleF18.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.primaryBlue,
            ),
          ),
          hGap25,
          RatingSummaryItem(
            averageRating: _calculateAverageRating(),
            totalReviews: widget.reviews?.length ?? 0,
          ),
          hGap20,
          if (widget.reviews != null && widget.reviews!.isNotEmpty)
            Column(
              children: [
                ...widget.reviews!
                    .take(3)
                    .map(
                      (review) => Padding(
                        padding: const EdgeInsets.only(bottom: 15),
                        child: ReviewItem(
                          review: ReviewModel(
                            name: 'User ${review.userId ?? '—'}',
                            imageUrl: '',
                            reviewText: review.review ?? '',
                            rating: review.rating ?? 0,
                            daysAgo: _formatDate(review.createdAt),
                          ),
                        ),
                      ),
                    ),
                if (widget.reviews!.length > 3)
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: AppColors.white,
                      foregroundColor: AppColors.primaryBlue,
                      side: const BorderSide(color: AppColors.primaryBlue),
                    ),
                    onPressed: () => _showAllReviewsDialog(
                      context,
                      widget.reviews!,
                    ),
                    child: Text(context.tr.show_all),
                  ),
              ],
            ),
          if (widget.reviews == null || widget.reviews!.isEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 15),
              child: Text(
                context.tr.No_results_found,
                style: CustomTextStyle.kTextStyleF14,
              ),
            ),
          hGap15,
          Align(
            alignment: Alignment.centerRight,
            heightFactor: 1,
            child: Wrap(
              spacing: 4.w,
              children: List.generate(
                5,
                (index) {
                  final starValue = index + 1;
                  final isFilled = starValue <= _selectedRating;
                  return IconButton(
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints.tight(Size(32.w, 32.w)),
                    onPressed: () {
                      setState(() {
                        _selectedRating = starValue;
                      });
                    },
                    icon: Icon(
                      Icons.star,
                      color: isFilled
                          ? AppColors.brightYellow
                          : AppColors.grey.shade400,
                      size: 28.sp,
                    ),
                  );
                },
              ),
            ),
          ),
          hGap25,
          CustomFormField(
            controller: _reviewController,
            hint: context.tr.review,
            stream: const Stream.empty(),
            //maxLines: 4,
            onChanged: (value) {
              setState(() {
                _currentReview = value;
              });
            },
            trailingButton: SizedBox(
              width: 60.w,
              height: 52.h,
              child: Center(
                child: BlocBuilder<PostReviewCubit, PostReviewState>(
                  builder: (context, state) {
                    final isLoading = state is PostReviewLoading;
                    final canSubmit =
                        _selectedRating > 0 &&
                        _currentReview.trim().isNotEmpty &&
                        !isLoading;

                    return IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      onPressed: canSubmit
                          ? () => _handleReviewSubmit(context, productId)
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
                                  ui.TextDirection.rtl,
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
          hGap25,
          //const CarouselServiceWidget(),
          hGap25,
        ],
      ),
    );
  }

  void _handleSubmit(BuildContext context, int productId) {
    final text = _currentComment.trim();
    if (text.isEmpty) return;
    context.read<PostCommentCubit>().submit(
      productId: productId,
      comment: text,
    );
  }

  void _handleReviewSubmit(BuildContext context, int productId) {
    final text = _currentReview.trim();
    if (text.isEmpty || _selectedRating == 0) return;
    context.read<PostReviewCubit>().submit(
      productId: productId,
      rating: _selectedRating,
      review: text,
    );
  }

  void _runAfterFrame(VoidCallback action) {
    if (!mounted) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      action();
    });
  }

  double _calculateAverageRating() {
    if (widget.reviews == null || widget.reviews!.isEmpty) {
      return 0.0;
    }
    final totalRating = widget.reviews!
        .map((r) => r.rating ?? 0)
        .fold(0, (sum, rating) => sum + rating);
    return totalRating / widget.reviews!.length;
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
                    return Padding(
                      padding: EdgeInsets.only(bottom: 15.h),
                      child: ReviewItem(
                        review: ReviewModel(
                          name: _formatUserName(comment.user),
                          imageUrl: '',
                          reviewText: comment.comment ?? '',
                          rating: 0,
                          daysAgo: _formatDate(comment.createdAt),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAllReviewsDialog(
    BuildContext context,
    List<AdvertisementReview> reviews,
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
                    context.tr.reviews,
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
                  itemCount: reviews.length,
                  itemBuilder: (context, index) {
                    final review = reviews[index];
                    return Padding(
                      padding: EdgeInsets.only(bottom: 15.h),
                      child: ReviewItem(
                        review: ReviewModel(
                          name: 'User ${review.userId ?? '—'}',
                          imageUrl: '',
                          reviewText: review.review ?? '',
                          rating: review.rating ?? 0,
                          daysAgo: _formatDate(review.createdAt),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatUserName(CommentUser? user) {
    final first = user?.firstName?.trim() ?? '';
    final last = user?.lastName?.trim() ?? '';
    final name = [first, last].where((value) => value.isNotEmpty).join(' ');
    return name.isEmpty ? '—' : name;
  }

  String _formatDate(String? value) {
    if (value == null || value.isEmpty) return '';
    final parsed = DateTime.tryParse(value);
    if (parsed == null) return value;
    return DateFormat('dd MMM yyyy, HH:mm').format(parsed.toLocal());
  }
}
