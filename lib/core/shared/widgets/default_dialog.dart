import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';

/// The single reusable confirm/cancel dialog used across the app (exit-app,
/// logout, delete-account, ...) — an icon badge, a title, an optional
/// message, then a cancel button beside a colored confirm button.
class DefaultAlertDialog extends StatelessWidget {
  const DefaultAlertDialog({
    required this.title,
    required this.confirmText,
    required this.cancelText,
    super.key,
    this.message,
    this.icon = Icons.help_outline_rounded,
    this.isDestructive = false,
    this.onConfirm,
    this.onCancel,
  });

  final String title;
  final String? message;
  final String confirmText;
  final String cancelText;
  final IconData icon;

  /// Colors the confirm button (and the icon badge) red instead of primary
  /// blue — for actions like logout/delete that can't be easily undone.
  final bool isDestructive;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final accentColor = isDestructive ? AppColors.error : AppColors.primary;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: 24.w),
      backgroundColor: AppColors.white,
      child: Padding(
        padding: EdgeInsets.fromLTRB(20.w, 28.h, 20.w, 20.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64.w,
              height: 64.w,
              decoration: BoxDecoration(
                color: accentColor.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: accentColor, size: 30.sp),
            ),
            SizedBox(height: 16.h),
            Text(
              title,
              textAlign: TextAlign.center,
              style: CustomTextStyle.kTextStyleF16.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.black,
              ),
            ),
            if (message != null) ...[
              SizedBox(height: 8.h),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: CustomTextStyle.kTextStyleF13.copyWith(
                  color: AppColors.grey.shade500,
                ),
              ),
            ],
            SizedBox(height: 24.h),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onCancel,
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppColors.grey.shade200),
                      foregroundColor: AppColors.grey.shade600,
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    child: Text(
                      cancelText,
                      style: CustomTextStyle.kTextStyleF14.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.grey.shade600,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: OutlinedButton(
                    onPressed: onConfirm,
                    style: OutlinedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: accentColor,
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    child: Text(
                      confirmText,
                      style: CustomTextStyle.kTextStyleF14.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
