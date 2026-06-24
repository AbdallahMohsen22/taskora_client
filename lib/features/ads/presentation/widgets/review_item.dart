import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/shared/models/review_model.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';

class ReviewItem extends StatelessWidget {
  const ReviewItem({
    required this.review,
    super.key,
  });
  final ReviewModel review;

  @override
  Widget build(BuildContext context) {
    return Container(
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
                review.daysAgo,
                style: CustomTextStyle.kTextStyleF10.copyWith(
                  color: AppColors.grey.shade500,
                ),
              ),
              const Spacer(),
              if (review.rating > 0) ...[
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(
                    5,
                    (index) => Icon(
                      Icons.star,
                      color: index < review.rating
                          ? AppColors.brightYellow
                          : AppColors.grey.shade400,
                      size: 14.sp,
                    ),
                  ),
                ),
                wGap10,
              ],
              Text(
                review.name,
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
              review.reviewText,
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
}
