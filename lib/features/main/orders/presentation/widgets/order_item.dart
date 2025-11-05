import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/extensions/date_extensions.dart';
import 'package:taskora/core/helpers/api_helper.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/main/orders/data/models/get_all_orders_response_model.dart';
import 'package:taskora/generated/assets.dart';

class OrderItem extends StatelessWidget {
  const OrderItem({required this.order, super.key});

  final OrdersModel order;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey.withValues(alpha: 0.04),
            blurRadius: 1,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: EdgeInsets.all(16.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                context.tr.request_number,
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(
                width: 4.w,
              ),
              Text(
                '#${order.orderNumber ?? order.id ?? ''}',
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  fontWeight: FontWeight.w400,
                ),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 10.w,
                  vertical: 8.h,
                ),
                decoration: BoxDecoration(
                  color: getOrderStatusColor(order.status ?? 'pending'),
                  borderRadius: BorderRadius.circular(5.r),
                ),
                child: Text(
                  getOrderStatusText(context, order.status ?? 'pending'),
                  style: CustomTextStyle.kTextStyleF10.copyWith(
                    fontWeight: FontWeight.w400,
                    color: AppColors.white,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 18.h,
          ),
          Row(
            children: [
              SvgPicture.asset(
                Assets.svgsLocation,
                colorFilter: ColorFilter.mode(
                  AppColors.grey.shade400,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(
                width: 12.w,
              ),
              Flexible(
                child: Text(
                  _getLocationText(),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: CustomTextStyle.kTextStyleF12.copyWith(
                    fontWeight: FontWeight.w400,
                    color: AppColors.grey.shade400,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 12.h,
          ),
          Row(
            children: [
              SvgPicture.asset(
                Assets.svgsTime,
                colorFilter: ColorFilter.mode(
                  AppColors.grey.shade400,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(
                width: 12.w,
              ),
              Text(
                context.tr.date,
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey.shade400,
                ),
              ),
              const Spacer(),
              Text(
                _getFormattedDate(),
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey.shade400,
                ),
              ),
            ],
          ),
          SizedBox(
            height: 12.h,
          ),
          Row(
            children: [
              SvgPicture.asset(
                Assets.svgsService,
                colorFilter: ColorFilter.mode(
                  AppColors.grey.shade400,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(
                width: 12.w,
              ),
              Text(
                context.tr.services,
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey.shade400,
                ),
              ),
              const Spacer(),
              Text(
                "01 ${context.tr.service}",
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey.shade400,
                ),
              ),
            ],
          ),
          Divider(
            height: 20.h,
            thickness: 1.h,
            color: AppColors.grey.shade300,
          ),
          Row(
            children: [
              Text(
                context.tr.total_price,
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey.shade400,
                ),
              ),
              const Spacer(),
              Text(
                order.details?.totalPrice ?? context.tr.unknown,
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.grey.shade400,
                ),
              ),
            ],
          ),
          SizedBox(
            height: 10.h,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: ElevatedButton(
              onPressed: () {
                // Navigate to ThirdStepBookingView with order ID
                final orderId = order.id;
                if (orderId != null) {
                  Navigator.of(context).pushNamed(
                    Routes.thirdStepBooking,
                    arguments: {'orderId': orderId},
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.r),
                ),
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                context.tr.follow_up_on_the_order,
                style: CustomTextStyle.kTextStyleF10.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getLocationText() {
    // You can customize this based on your needs
    // For now, return empty or a placeholder
    return 'Location data'; // TODO: Extract from order data
  }

  String _getFormattedDate() {
    if (order.startDate != null) {
      try {
        final date = DateTime.parse(order.startDate!);
        return date.stringFormat(DateFormatType.shortDayMonthYear);
      } catch (e) {
        return order.startDate ?? '';
      }
    }
    if (order.createdAt != null) {
      try {
        final date = DateTime.parse(order.createdAt!);
        return date.stringFormat(DateFormatType.shortDayMonthYear);
      } catch (e) {
        return order.createdAt ?? '';
      }
    }
    return '';
  }
}
