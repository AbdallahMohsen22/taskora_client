import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/booking/presentation/widgets/total_service_container_item.dart';

class TotalServiceContainer extends StatelessWidget {
  final String? paymentMethod;
  final String? subtotal;
  final String? serviceFee;
  final String? total;

  const TotalServiceContainer({
    super.key,
    this.paymentMethod,
    this.subtotal,
    this.serviceFee,
    this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.grey.shade100,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr.total_service_cost,
            style: CustomTextStyle.kTextStyleF14.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          hGap15,
          if (paymentMethod != null)
            TotalServiceContainerItem(
              serviceTitle: context.tr.payment_method,
              serviceValue: paymentMethod!,
            ),
          if (paymentMethod != null) hGap15,
          if (subtotal != null)
            TotalServiceContainerItem(
              serviceTitle: context.tr.subtotal,
              serviceValue: subtotal!,
            ),
          if (subtotal != null) hGap15,
          if (serviceFee != null)
            TotalServiceContainerItem(
              serviceTitle: context.tr.serviceFee,
              serviceValue: serviceFee!,
            ),
          if (serviceFee != null) hGap15,
          if (total != null)
            TotalServiceContainerItem(
              serviceTitle: context.tr.total_service_cost_with_vat,
              serviceValue: total!,
            ),
        ],
      ),
    );
  }
}
