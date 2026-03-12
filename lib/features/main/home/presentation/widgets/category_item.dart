import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/constants/api_constants.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/arguments.dart';
import 'package:taskora/core/shared/cubits/language_cubit/language_cubit.dart';
import 'package:taskora/core/shared/cubits/language_cubit/language_state.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/main/home/data/models/categories_response_model.dart';
import 'package:taskora/features/main/home/presentation/widgets/build_fallback_image.dart';

class CategoryItemWidget extends StatelessWidget {
  const CategoryItemWidget({
    required this.category,
    this.width,
    super.key,
  });

  final CategoryItem category;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushNamed(
          Routes.services,
          arguments: CategoriesArguments(category: category),
        );
      },
      child: Container(
        width: width,
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 60.h,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: category.image != null && category.image!.isNotEmpty
                      ? CachedNetworkImage(
                          imageUrl: category.image!.startsWith('http')
                              ? category.image!
                              : "${ApiConstants.imageUrl}${category.image}",
                          height: 160.h,
                          width: double.infinity,
                          fit: BoxFit.contain,
                          errorWidget: (context, error, stackTrace) {
                            return const BuildFallbackImage();
                          },
                          progressIndicatorBuilder:
                              (context, child, loadingProgress) {
                                return Container(
                                  height: 160.h,
                                  color: AppColors.grey.withValues(alpha: 0.1),
                                  child: const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                );
                              },
                        )
                      : const BuildFallbackImage(),
                ),
              ),
            ),
            SizedBox(height: 10.h),
            BlocBuilder<LanguageCubit, LanguageState>(
              builder: (context, languageState) {
                final isArabic = languageState.locale.languageCode == 'ar';
                return Text(
                  isArabic ? (category.nameAr ?? '') : (category.nameEn ?? ''),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: CustomTextStyle.kTextStyleF10.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                  textAlign: TextAlign.center,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
