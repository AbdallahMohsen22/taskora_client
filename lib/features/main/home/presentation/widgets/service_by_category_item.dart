import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/shared/cubits/language_cubit/language_cubit.dart';
import 'package:taskora/core/shared/cubits/language_cubit/language_state.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/main/home/data/models/services_by_category_response_model.dart';

class ServiceByCategoryItem extends StatelessWidget {
  const ServiceByCategoryItem({
    required this.service,
    this.width,
    super.key,
  });

  final ServiceItemModel service;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: Colors.grey.shade200,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Teal + button on the left
          Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              Icons.add,
              color: Colors.white,
              size: 24.sp,
            ),
          ),
          SizedBox(width: 16.w),
          // Service name in the center
          Expanded(
            child: BlocBuilder<LanguageCubit, LanguageState>(
              builder: (context, languageState) {
                final isArabic = languageState.locale.languageCode == 'ar';
                return Text(
                  isArabic ? service.nameAr ?? '' : service.nameEn ?? '',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.black,
                  ),
                );
              },
            ),
          ),
          SizedBox(width: 16.w),
          // Price on the right
          if (service.price != null)
            Text(
              '${service.price}',
              style: CustomTextStyle.kTextStyleF14.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.black,
              ),
            ),
        ],
      ),
    );
  }
}
