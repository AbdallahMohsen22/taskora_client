import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';

class RatingSummaryItem extends StatelessWidget {
  const RatingSummaryItem({
    super.key,
    this.averageRating,
    this.totalReviews,
  });

  final double? averageRating;
  final int? totalReviews;

  @override
  Widget build(BuildContext context) {
    final avgRating = averageRating ?? 0.0;
    final total = totalReviews ?? 0;
    final roundedRating = avgRating.toStringAsFixed(1);
    final fullStars = avgRating.floor();
    final hasHalfStar = (avgRating - fullStars) >= 0.5;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.grey.shade50,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: AppColors.grey.shade200,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(
                roundedRating,
                style: CustomTextStyle.kTextStyleF28.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),
              wGap10,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: List.generate(
                      5,
                      (index) => Icon(
                        index < fullStars
                            ? Icons.star
                            : (index == fullStars && hasHalfStar
                                ? Icons.star_half
                                : Icons.star_border),
                        color: index < fullStars || (index == fullStars && hasHalfStar)
                            ? AppColors.goldenYellow
                            : AppColors.grey.shade300,
                        size: 15.sp,
                      ),
                    ),
                  ),
                  hGap5,
                  Text(
                    "$total ${context.tr.reviews}",
                    style: CustomTextStyle.kTextStyleF10.copyWith(
                      color: AppColors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ],
          ),
          if (total > 0)
            SizedBox(
              width: 58.w,
              height: 28.h,
              child: Stack(
                children: [
                  PositionedDirectional(
                    start: 0,
                    child: _buildAvatar(0),
                  ),
                  if (total > 1)
                    PositionedDirectional(
                      start: 14.w,
                      child: _buildAvatar(1),
                    ),
                  if (total > 2)
                    PositionedDirectional(
                      start: 28.w,
                      child: total > 3
                          ? _buildMoreAvatar(total - 3)
                          : _buildAvatar(2),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAvatar(int index) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.white, width: 1.5.w),
      ),
      child: CircleAvatar(
        radius: 12.r,
        backgroundColor: _getAvatarBgColor(index),
        child: Icon(
          Icons.person,
          color: _getAvatarIconColor(index),
          size: 14.sp,
        ),
      ),
    );
  }

  Widget _buildMoreAvatar(int extraCount) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.white, width: 1.5.w),
      ),
      child: CircleAvatar(
        radius: 12.r,
        backgroundColor: AppColors.primaryBlue.withValues(alpha: 0.1),
        child: Text(
          '+$extraCount',
          style: TextStyle(
            color: AppColors.primaryBlue,
            fontWeight: FontWeight.bold,
            fontSize: 9.sp,
          ),
        ),
      ),
    );
  }

  Color _getAvatarBgColor(int index) {
    switch (index % 3) {
      case 0:
        return AppColors.grey.shade100;
      case 1:
        return AppColors.grey.shade200;
      default:
        return AppColors.grey.shade300;
    }
  }

  Color _getAvatarIconColor(int index) {
    switch (index % 3) {
      case 0:
        return AppColors.grey.shade400;
      case 1:
        return AppColors.grey.shade500;
      default:
        return AppColors.grey.shade600;
    }
  }
}
