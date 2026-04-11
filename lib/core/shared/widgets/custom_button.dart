import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';

class CustomBtn extends StatelessWidget {
  const CustomBtn({
    required this.label,
    required this.onPressed,
    super.key,
    this.stream, // Keeping for backward compatibility but won't be used unless needed
    this.condition = true,
    this.isLoading = false,
    this.isUpperCase = false,
    this.borderRadius,
    this.fgColor,
    this.bgColor,
    this.borderColor,
    this.textStyle,
    this.width,
    this.height,
  });

  /// Keeping stream for now but using condition/isLoading as primary controls
  final Stream? stream;
  final bool condition;
  final bool isLoading;
  final String label;
  final VoidCallback? onPressed;
  final bool isUpperCase;
  final double? borderRadius;
  final Color? bgColor;
  final Color? fgColor;
  final Color? borderColor;
  final TextStyle? textStyle;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 55.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor ?? (condition ? AppColors.primaryBlue : AppColors.grey.shade300),
          foregroundColor: fgColor ?? AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 12.r),
            side: BorderSide(
              color: borderColor ?? Colors.transparent,
              width: 1.w,
            ),
          ),
          elevation: condition ? 2 : 0,
        ),
        onPressed: (condition && !isLoading) ? onPressed : null,
        child: isLoading
            ? SizedBox(
                height: 20.h,
                width: 20.h,
                child: const CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
                ),
              )
            : Text(
                isUpperCase ? label.toUpperCase() : label,
                style: (textStyle ?? CustomTextStyle.kBtnTextStyle).copyWith(
                  color: condition ? (fgColor ?? AppColors.white) : AppColors.grey.shade600,
                ),
                textAlign: TextAlign.center,
              ),
      ),
    );
  }
}
