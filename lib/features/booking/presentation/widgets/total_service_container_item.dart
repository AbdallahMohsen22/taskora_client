import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';

class TotalServiceContainerItem extends StatelessWidget {
  const TotalServiceContainerItem({
    required this.serviceTitle,
    required this.serviceValue,
    this.emphasize = false,
    super.key,
  });
  final String serviceTitle;
  final String serviceValue;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            serviceTitle,
            style: CustomTextStyle.kTextStyleF12.copyWith(
              color: AppColors.grey.shade500,
              fontWeight: emphasize ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
          SizedBox(width: 12.w),
          Flexible(
            child: Text(
              serviceValue,
              textAlign: TextAlign.end,
              style: CustomTextStyle.kTextStyleF12.copyWith(
                fontWeight: emphasize ? FontWeight.w700 : FontWeight.w500,
                color: emphasize
                    ? AppColors.primary.shade500
                    : AppColors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
