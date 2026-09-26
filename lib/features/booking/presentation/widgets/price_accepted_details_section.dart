import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/intent_utils.dart';
import 'package:taskora/features/main/orders/data/order_details_response_model.dart';

// Shown once a technician_priced order's price has been decided
// (accept_price == true) — the accept/reject-price banner disappears at
// that point (can_accept_price/can_reject_price both go false), so this is
// what replaces it: the finalized price breakdown, service/branch identity
// in the app's current language, and a way to actually reach the assigned
// technician.
class PriceAcceptedDetailsSection extends StatelessWidget {
  const PriceAcceptedDetailsSection({required this.orderData, super.key});

  final OrderDetailsData orderData;

  String _paymentMethodLabel(BuildContext context, String? method) {
    switch (method?.toLowerCase()) {
      case 'cash':
        return context.tr.cash;
      case 'online':
        return context.tr.pay_online;
      default:
        return method ?? '';
    }
  }

  String _riyal(BuildContext context, String? raw) {
    if (raw == null) return '';
    final value = num.tryParse(raw);
    return value != null ? context.tr.riyal(value) : raw;
  }

  @override
  Widget build(BuildContext context) {
    final details = orderData.details;
    final service = orderData.service;
    final branch = orderData.branch;
    final technician = orderData.technician;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final serviceName = service != null
        ? (isArabic
              ? (service.nameAr ?? service.nameEn ?? '')
              : (service.nameEn ?? service.nameAr ?? ''))
        : null;
    final branchName = branch != null
        ? (isArabic
              ? (branch.nameAr ?? branch.nameEn ?? '')
              : (branch.nameEn ?? branch.nameAr ?? ''))
        : null;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.success.withValues(alpha: 0.25)),
        boxShadow: [
          BoxShadow(
            color: AppColors.success.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36.w,
                height: 36.w,
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.success,
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Text(
                  context.tr.priceAcceptedTitle,
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.success,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.success,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  context.tr.priceAcceptedStatus,
                  style: CustomTextStyle.kTextStyleF10.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          if (details != null) ...[
            SizedBox(height: 16.h),
            if (details.pricePerService != null)
              _InfoRow(
                label: context.tr.pricePerServiceLabel,
                value: _riyal(context, details.pricePerService),
              ),
            if (details.discountValue != null)
              _InfoRow(
                label: context.tr.discountValueLabel,
                value: context.tr.riyal(details.discountValue!),
              ),
            if (details.addedValue != null)
              _InfoRow(
                label: context.tr.addedValueLabel,
                value: context.tr.riyal(details.addedValue!),
              ),
            if (details.subTotalPrice != null)
              _InfoRow(
                label: context.tr.subtotal,
                value: _riyal(context, details.subTotalPrice),
              ),
            if (details.totalPrice != null)
              _InfoRow(
                label: context.tr.total_service_cost_with_vat,
                value: _riyal(context, details.totalPrice),
                emphasize: true,
              ),
            if (details.paymentMethod != null)
              _InfoRow(
                label: context.tr.payment_method,
                value: _paymentMethodLabel(context, details.paymentMethod),
              ),
          ],
          if (serviceName != null && serviceName.isNotEmpty) ...[
            _SectionDivider(title: context.tr.service),
            _InfoRow(label: context.tr.name, value: serviceName),
          ],
          if (branchName != null && branchName.isNotEmpty) ...[
            _SectionDivider(title: context.tr.branch),
            _InfoRow(label: context.tr.name, value: branchName),
          ],
          if (technician != null) ...[
            _SectionDivider(title: context.tr.technicianDetails),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${technician.firstName ?? ''} ${technician.lastName ?? ''}'
                            .trim(),
                        style: CustomTextStyle.kTextStyleF13.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (technician.phone != null &&
                          technician.phone!.isNotEmpty) ...[
                        SizedBox(height: 4.h),
                        Text(
                          technician.phone!,
                          style: CustomTextStyle.kTextStyleF12.copyWith(
                            color: AppColors.grey.shade600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (technician.phone != null && technician.phone!.isNotEmpty)
                  GestureDetector(
                    onTap: () => IntentUtils.makePhoneCall(technician.phone!),
                    child: Container(
                      padding: EdgeInsets.all(8.r),
                      decoration: BoxDecoration(
                        color: AppColors.primaryBlue.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.phone_rounded,
                        size: 18.sp,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _SectionDivider extends StatelessWidget {
  const _SectionDivider({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 16.h, bottom: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(height: 1, color: AppColors.grey.shade100),
          SizedBox(height: 10.h),
          Text(
            title,
            style: CustomTextStyle.kTextStyleF12.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  final String label;
  final String value;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: CustomTextStyle.kTextStyleF12.copyWith(
              color: AppColors.grey.shade600,
              fontWeight: emphasize ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
          SizedBox(width: 12.w),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: CustomTextStyle.kTextStyleF12.copyWith(
                fontWeight: emphasize ? FontWeight.w700 : FontWeight.w600,
                color: emphasize ? AppColors.primaryBlue : AppColors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
