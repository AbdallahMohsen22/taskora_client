import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/booking/presentation/widgets/total_service_container_item.dart';
import 'package:taskora/generated/assets.dart';

class TotalServiceContainer extends StatelessWidget {

  const TotalServiceContainer({
    super.key,
    this.paymentMethod,
    this.subtotal,
    this.serviceFee,
    this.total,
    this.discountValue,
    this.addedValue,
    this.pricePerService,
    this.acceptPrice,
  });
  final String? paymentMethod;
  final String? subtotal;
  final String? serviceFee;
  final String? total;
  final String? discountValue;
  final String? addedValue;
  final String? pricePerService;
  final String? acceptPrice;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey.withValues(alpha: 0.06),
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
                  color: AppColors.primary.shade500.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: SvgPicture.asset(
                    Assets.svgsWallet,
                    width: 18.w,
                    colorFilter: ColorFilter.mode(
                      AppColors.primary.shade500,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Text(
                  context.tr.total_service_cost,
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(top: 14.h, bottom: 8.h),
            child: Divider(height: 1, color: AppColors.grey.shade100),
          ),
          if (pricePerService != null)
            TotalServiceContainerItem(
              serviceTitle: context.tr.pricePerServiceLabel,
              serviceValue: pricePerService!,
            ),
          if (discountValue != null)
            TotalServiceContainerItem(
              serviceTitle: context.tr.discountValueLabel,
              serviceValue: discountValue!,
            ),
          if (addedValue != null)
            TotalServiceContainerItem(
              serviceTitle: context.tr.addedValueLabel,
              serviceValue: addedValue!,
            ),
          if (subtotal != null)
            TotalServiceContainerItem(
              serviceTitle: context.tr.subtotal,
              serviceValue: subtotal!,
            ),
          if (acceptPrice != null)
            TotalServiceContainerItem(
              serviceTitle: context.tr.acceptPrice,
              serviceValue: acceptPrice!,
            ),
          if (total != null)
            TotalServiceContainerItem(
              serviceTitle: context.tr.total_service_cost_with_vat,
              serviceValue: total!,
              emphasize: true,
            ),
          if (paymentMethod != null)
            TotalServiceContainerItem(
              serviceTitle: context.tr.payment_method,
              serviceValue: paymentMethod!,
            ),
        ],
      ),
    );
  }
}
