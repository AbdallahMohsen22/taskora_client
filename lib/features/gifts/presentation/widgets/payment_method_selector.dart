import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/generated/assets.dart';

// Backend only accepts 'wallet' or 'credit' for payment_method — the three
// card-brand icons below are just what Moyasar's hosted checkout supports
// for the 'credit' path, they don't map to distinct backend values on their
// own, so selecting one now also selects 'credit' as a side effect.
class PaymentMethodSelector extends StatelessWidget {
  const PaymentMethodSelector({
    required this.selected,
    required this.onChanged,
    super.key,
  });

  /// 'wallet' or 'credit', or null when nothing is chosen yet.
  final String? selected;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: _OptionTile(
                label: context.tr.wallet,
                icon: Icons.account_balance_wallet_outlined,
                isSelected: selected == 'wallet',
                onTap: () => onChanged('wallet'),
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: _OptionTile(
                label: context.tr.pay_online,
                icon: Icons.credit_card_rounded,
                isSelected: selected == 'credit',
                onTap: () => onChanged('credit'),
              ),
            ),
          ],
        ),
        if (selected == 'credit') ...[
          SizedBox(height: 12.h),
          Row(
            children: [
              SvgPicture.asset(Assets.svgsApplePay, height: 24.h),
              SizedBox(width: 12.w),
              SvgPicture.asset(Assets.svgsMada, height: 24.h),
              SizedBox(width: 12.w),
              SvgPicture.asset(Assets.svgsVisaOrMasterCard, height: 24.h),
            ],
          ),
        ],
      ],
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 10.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: isSelected ? AppColors.primaryBlue : AppColors.grey.shade100,
            width: 2,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x19000000),
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18.sp,
              color: isSelected ? AppColors.primaryBlue : AppColors.grey,
            ),
            SizedBox(width: 6.w),
            Text(
              label,
              style: CustomTextStyle.kTextStyleF12.copyWith(
                fontWeight: FontWeight.w600,
                color: isSelected ? AppColors.primaryBlue : AppColors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
