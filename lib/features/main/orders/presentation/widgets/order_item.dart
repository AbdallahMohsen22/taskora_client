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
    final statusColor = getOrderStatusColor(order.status ?? 'pending');
    final serviceName = _getServiceName();

    return Container(
      margin: EdgeInsets.only(bottom: 14.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14.r),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => _navigateToDetails(context),
          child: Padding(
            padding: EdgeInsets.all(16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 42.w,
                      height: 42.w,
                      decoration: BoxDecoration(
                        color: AppColors.primary.shade500.withValues(
                          alpha: 0.1,
                        ),
                        borderRadius: BorderRadius.circular(11.r),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          Assets.svgsService,
                          width: 20.w,
                          colorFilter: ColorFilter.mode(
                            AppColors.primary.shade500,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            serviceName.isNotEmpty
                                ? serviceName
                                : context.tr.services,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: CustomTextStyle.kTextStyleF14.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 3.h),
                          Text(
                            '${context.tr.request_number} #${order.orderNumber ?? order.id ?? ''}',
                            style: CustomTextStyle.kTextStyleF11.copyWith(
                              color: AppColors.grey.shade400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Text(
                        _getStatusText(context),
                        style: CustomTextStyle.kTextStyleF10.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 14.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: AppColors.grey.shade50,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Column(
                    children: [
                      if (_getLocationText().isNotEmpty)
                        _InfoRow(
                          icon: Assets.svgsLocation,
                          value: _getLocationText(),
                        ),
                      _InfoRow(
                        icon: Assets.svgsCalendar,
                        label: context.tr.date,
                        value: _getFormattedDate(),
                      ),
                      _InfoRow(
                        icon: Assets.svgsService,
                        label: context.tr.services,
                        value:
                            "${_getServiceCount().toString().padLeft(2, '0')} ${context.tr.service}",
                        isLast: true,
                      ),
                    ],
                  ),
                ),
                if (order.status?.toLowerCase() == 'postponed' &&
                    (order.postponedDate != null ||
                        order.postponeReason != null))
                  Padding(
                    padding: EdgeInsets.only(top: 12.h),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(10.r),
                      decoration: BoxDecoration(
                        color: AppColors.accentOrange.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (order.postponedDate != null)
                            Text(
                              '${context.tr.date}: ${_getFormattedPostponedDate()}',
                              style: CustomTextStyle.kTextStyleF11.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppColors.accentOrange,
                              ),
                            ),
                          if (order.postponeReason != null &&
                              order.postponeReason!.isNotEmpty) ...[
                            SizedBox(height: 4.h),
                            Text(
                              order.postponeReason!,
                              style: CustomTextStyle.kTextStyleF11.copyWith(
                                color: AppColors.accentOrange,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                Divider(
                  height: 28.h,
                  thickness: 1.h,
                  color: AppColors.grey.shade100,
                ),
                Row(
                  children: [
                    SvgPicture.asset(
                      Assets.svgsWallet,
                      width: 16.w,
                      colorFilter: ColorFilter.mode(
                        AppColors.primary.shade500,
                        BlendMode.srcIn,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.tr.total_price,
                          style: CustomTextStyle.kTextStyleF10.copyWith(
                            color: AppColors.grey.shade400,
                          ),
                        ),
                        Text(
                          order.details?.totalPrice ?? context.tr.unknown,
                          style: CustomTextStyle.kTextStyleF14.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary.shade500,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    ElevatedButton(
                      onPressed: () => _navigateToDetails(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 14.w,
                          vertical: 10.h,
                        ),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            context.tr.follow_up_on_the_order,
                            style: CustomTextStyle.kTextStyleF10.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppColors.white,
                            ),
                          ),
                          SizedBox(width: 4.w),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 10.sp,
                            color: AppColors.white,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _navigateToDetails(BuildContext context) {
    final orderId = order.id;
    if (orderId != null) {
      Navigator.of(
        context,
      ).pushNamed(Routes.thirdStepBooking, arguments: {'orderId': orderId});
    }
  }

  String _getServiceName() {
    final service = order.service;
    if (service == null) return '';
    final name = isEnglish()
        ? (service.nameEn ?? service.nameAr)
        : (service.nameAr ?? service.nameEn);
    return name ?? '';
  }

  String _getLocationText() {
    // The order itself carries no address — the branch it's served from is
    // the closest thing to a "location" the list endpoint actually returns.
    final branch = order.branch;
    if (branch == null) return '';
    final name = isEnglish()
        ? (branch.nameEn ?? branch.nameAr)
        : (branch.nameAr ?? branch.nameEn);
    return name ?? '';
  }

  int _getServiceCount() => 1 + (order.additionalServices?.length ?? 0);

  String _getStatusText(BuildContext context) {
    final serverLabel = isEnglish() ? order.statusLabelEn : order.statusLabelAr;
    if (serverLabel != null && serverLabel.isNotEmpty) return serverLabel;
    return getOrderStatusText(context, order.status ?? 'pending');
  }

  String _getFormattedPostponedDate() {
    final postponedDate = order.postponedDate;
    if (postponedDate == null) return '';
    try {
      final date = DateTime.parse(postponedDate);
      return date.stringFormat(DateFormatType.shortDayMonthYear);
    } catch (e) {
      return postponedDate;
    }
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

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.value,
    this.label,
    this.isLast = false,
  });

  final String icon;
  final String? label;
  final String value;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      decoration: isLast
          ? null
          : BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppColors.grey.shade100),
              ),
            ),
      child: Row(
        children: [
          SvgPicture.asset(
            icon,
            width: 15.w,
            colorFilter: ColorFilter.mode(
              AppColors.grey.shade400,
              BlendMode.srcIn,
            ),
          ),
          SizedBox(width: 10.w),
          if (label != null)
            Text(
              label!,
              style: CustomTextStyle.kTextStyleF12.copyWith(
                color: AppColors.grey.shade400,
              ),
            ),
          const Spacer(),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              style: CustomTextStyle.kTextStyleF12.copyWith(
                fontWeight: FontWeight.w500,
                color: AppColors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
