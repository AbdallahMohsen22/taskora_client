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
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.primaryBlue,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.black,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    padding: EdgeInsets.all(6.r),
                    child: const Icon(
                      Icons.star,
                      color: AppColors.goldYellow,
                      size: 20,
                    ),
                  ),
                  wGap10,
                  Text(
                    roundedRating,
                    style: CustomTextStyle.kTextStyleF18.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              hGap5,
              Text(
                "$total ${context.tr.reviews}",
                style: CustomTextStyle.kTextStyleF9.copyWith(
                  color: AppColors.white,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                        : AppColors.grey.shade400,
                    size: 20.sp,
                  ),
                ),
              ),
              hGap10,
              Row(
                children: [
                  CircleAvatar(
                    radius: 14.r,
                    backgroundColor: AppColors.grey.shade300,
                    child: Icon(
                      Icons.person,
                      color: AppColors.grey.shade600,
                      size: 16.sp,
                    ),
                  ),
                  wGap0,
                  CircleAvatar(
                    radius: 14.r,
                    backgroundColor: AppColors.grey.shade300,
                    child: Icon(
                      Icons.person,
                      color: AppColors.grey.shade600,
                      size: 16.sp,
                    ),
                  ),
                  wGap0,
                  CircleAvatar(
                    radius: 14.r,
                    backgroundColor: AppColors.grey.shade300,
                    child: Icon(
                      Icons.person,
                      color: AppColors.grey.shade600,
                      size: 16.sp,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
