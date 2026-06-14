import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:intl/intl.dart';
import 'package:taskora/features/comments/data/models/get_comments_response_model.dart';
import 'package:taskora/generated/assets.dart';

class AuctionCommentItem extends StatelessWidget {
  const AuctionCommentItem({required this.comment, super.key});

  final CommentItem comment;

  @override
  Widget build(BuildContext context) {
    final userName = _formatUserName(comment.user);
    final createdAt = _formatDate(comment.createdAt);

    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.all(8.r),
      decoration: BoxDecoration(
        color: AppColors.grey.shade100,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            children: [
              Text(
                createdAt,
                style: CustomTextStyle.kTextStyleF10.copyWith(
                  color: AppColors.grey.shade500,
                ),
              ),
              const Spacer(),
              Text(
                userName,
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryBlue,
                ),
              ),
              wGap10,
              CircleAvatar(
                radius: 14.sp,
                backgroundColor: AppColors.grey.shade300,
                child: Icon(
                  Icons.person,
                  color: AppColors.grey.shade600,
                  size: 16.sp,
                ),
              ),
            ],
          ),
          hGap8,
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              comment.comment ?? '',
              textAlign: TextAlign.right,
              style: CustomTextStyle.kTextStyleF11.copyWith(
                color: AppColors.black,
              ),
            ),
          ),
        ],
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
