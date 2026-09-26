import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/shared/widgets/progress_indicator_widget.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/booking/presentation/widgets/status_message_widget.dart';
import 'package:taskora/features/booking/presentation/widgets/tracking_steps_widget.dart';

class TrackingOrderStatusContainer extends StatelessWidget {
  const TrackingOrderStatusContainer({
    required this.currentTrackingStep,
    this.statusLabel,
    this.cancellationReason,
    this.postponedDate,
    this.postponeReason,
    super.key,
  });

  final int currentTrackingStep;

  /// The backend's own bilingual label for the order's current status —
  /// shown as the heading on the cancelled/postponed banners when present,
  /// since it's more accurate than a client-side guess at wording.
  final String? statusLabel;
  final String? cancellationReason;
  final String? postponedDate;
  final String? postponeReason;

  String _formatPostponedDate(String raw) {
    try {
      return DateFormat('dd/MM/yyyy • hh:mm a').format(DateTime.parse(raw));
    } catch (e) {
      return raw;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (currentTrackingStep == -1) {
      return _StatusBanner(
        icon: Icons.cancel_rounded,
        color: AppColors.error,
        title: statusLabel ?? context.tr.order_cancelled,
        rows: [
          if (cancellationReason != null && cancellationReason!.isNotEmpty)
            _StatusRow(label: context.tr.reasonLabel, value: cancellationReason!),
        ],
      );
    }

    if (currentTrackingStep == -2) {
      return _StatusBanner(
        icon: Icons.event_busy_rounded,
        color: AppColors.accentOrange,
        title: statusLabel ?? context.tr.orderPostponedTitle,
        rows: [
          if (postponedDate != null && postponedDate!.isNotEmpty)
            _StatusRow(
              label: context.tr.newDateLabel,
              value: _formatPostponedDate(postponedDate!),
            ),
          if (postponeReason != null && postponeReason!.isNotEmpty)
            _StatusRow(label: context.tr.reasonLabel, value: postponeReason!),
        ],
      );
    }

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          if (currentTrackingStep == 3)
            Container(
              width: 56.w,
              height: 56.w,
              decoration: BoxDecoration(
                color: AppColors.success.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check_rounded,
                color: AppColors.success,
                size: 32.sp,
              ),
            )
          else
            const ProgressIndicatorWidget(),
          hGap20,
          StatusMessageWidget(
            currentStep: currentTrackingStep,
          ),
          hGap20,
          TrackingStepsWidget(
            currentStep: currentTrackingStep,
          ),
        ],
      ),
    );
  }
}

class _StatusRow {
  const _StatusRow({required this.label, required this.value});
  final String label;
  final String value;
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({
    required this.icon,
    required this.color,
    required this.title,
    this.rows = const [],
  });

  final IconData icon;
  final Color color;
  final String title;
  final List<_StatusRow> rows;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: color.withValues(alpha: 0.25)),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 22.sp),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    color: color,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                for (final row in rows) ...[
                  SizedBox(height: 8.h),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: '${row.label}: ',
                          style: CustomTextStyle.kTextStyleF12.copyWith(
                            color: color,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        TextSpan(
                          text: row.value,
                          style: CustomTextStyle.kTextStyleF12.copyWith(
                            color: color,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
