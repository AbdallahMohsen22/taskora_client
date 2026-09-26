import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/main/orders/data/order_details_response_model.dart';

class OrderDetailsWidget extends StatelessWidget {
  const OrderDetailsWidget({
    super.key,
    this.location,
    this.orderData,
  });

  final String? location;
  final OrderDetailsData? orderData;

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    // Extract branch name
    final branchName = orderData?.branch != null
        ? (isArabic
              ? (orderData!.branch!.nameAr ?? orderData!.branch!.nameEn ?? '')
              : (orderData!.branch!.nameEn ?? orderData!.branch!.nameAr ?? ''))
        : null;

    // Extract payment method
    final rawPaymentMethod = orderData?.details?.paymentMethod;
    final paymentMethod = rawPaymentMethod != null
        ? (rawPaymentMethod.toLowerCase() == 'online'
              ? context.tr.online
              : context.tr.cash)
        : null;

    // Extract order type
    final rawType = orderData?.type;
    final orderType = rawType != null
        ? (rawType.toLowerCase() == 'technician_priced'
              ? context.tr.technician_priced
              : context.tr.priced_service)
        : null;

    // Extract order date
    String? orderDate;
    if (orderData?.createdAt != null) {
      try {
        final dateTime = DateTime.parse(orderData!.createdAt!);
        orderDate =
            "${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}";
      } catch (_) {
        orderDate = orderData!.createdAt;
      }
    } else if (orderData?.startDate != null) {
      orderDate = orderData!.startDate;
    }

    final hasDetailedInfo = orderData != null;

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey.shade300.withValues(alpha: 0.1),
            blurRadius: 10.r,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                hasDetailedInfo && orderData!.orderNumber != null
                    ? context.tr.order_number(
                        orderData!.orderNumber!.toString(),
                      )
                    : context.tr.order_details,
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkGrey,
                ),
              ),
              if (hasDetailedInfo && orderData!.status != null)
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: _getStatusColor(
                      orderData!.status!,
                    ).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    _getStatusText(context, orderData!.status!),
                    style: CustomTextStyle.kTextStyleF12.copyWith(
                      color: _getStatusColor(orderData!.status!),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
          Divider(height: 24.h, color: AppColors.grey.shade100),
          if (hasDetailedInfo) ...[
            if (orderDate != null)
              _buildDetailRow(
                icon: const Icon(
                  Icons.calendar_today_outlined,
                  color: AppColors.primary,
                  size: 18,
                ),
                label: context.tr.order_date,
                value: orderDate,
              ),
            if (branchName != null)
              _buildDetailRow(
                icon: const Icon(
                  Icons.storefront_outlined,
                  color: AppColors.primary,
                  size: 18,
                ),
                label: context.tr.branch,
                value: branchName,
              ),
            if (orderType != null)
              _buildDetailRow(
                icon: const Icon(
                  Icons.info_outline,
                  color: AppColors.primary,
                  size: 18,
                ),
                label: context.tr.order_type,
                value: orderType,
              ),
            if (paymentMethod != null)
              _buildDetailRow(
                icon: const Icon(
                  Icons.payment_outlined,
                  color: AppColors.primary,
                  size: 18,
                ),
                label: context.tr.payment_method,
                value: paymentMethod,
              ),
          ],
          _buildDetailRow(
            icon: const Icon(
              Icons.location_on_outlined,
              color: AppColors.primary,
              size: 18,
            ),
            label: context.tr.address,
            value: location ?? context.tr.location_example,
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow({
    required Widget icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(6.r),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: icon,
          ),
          wGap10,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: CustomTextStyle.kTextStyleF12.copyWith(
                    color: AppColors.grey.shade500,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                hGap5,
                Text(
                  value,
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    color: AppColors.darkGrey,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getStatusText(BuildContext context, String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return context.tr.pending;
      case 'accepted':
        return context.tr.accepted;
      case 'completed':
        return context.tr.completed;
      case 'cancelled':
        return context.tr.cancelled;
      case 'technician_inspected':
        return context.tr.waiting_for_price_from_technician;
      case 'price_set':
        return context.tr.price_set;
      case 'postponed':
        return context.tr.postponed;
      default:
        return status;
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'accepted':
        return AppColors.primary;
      case 'completed':
        return AppColors.success;
      case 'cancelled':
        return AppColors.error;
      case 'technician_inspected':
        return Colors.blue;
      case 'price_set':
        return Colors.green;
      case 'postponed':
        return Colors.orange;
      default:
        return AppColors.grey;
    }
  }
}
