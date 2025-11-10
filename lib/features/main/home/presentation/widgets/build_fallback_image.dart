import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/theme/app_colors.dart';

class BuildFallbackImage extends StatelessWidget {

  const BuildFallbackImage({
    super.key,
    this.height,
    this.width,
  });
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 160.h,
      width: width ?? double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: AppColors.grey.withValues(alpha: 0.1),
      ),
      child: const Center(
        child: Icon(
          Icons.image_outlined,
          color: AppColors.grey,
        ),
      ),
    );
  }
}
