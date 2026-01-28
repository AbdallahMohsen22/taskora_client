import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:taskora/core/shared/widgets/quantity_action_button.dart';

class CartItemWidget extends StatelessWidget {
  const CartItemWidget({
    required this.item,
    required this.quantity,
    super.key,
  });

  final CartItemModel item;
  final int quantity;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.grey.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          // Image placeholder or actual image
          Container(
            width: 60.w,
            height: 60.h,
            decoration: BoxDecoration(
              color: AppColors.grey.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              Icons.build_circle_outlined,
              color: AppColors.primaryBlue,
              size: 30.sp,
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  "${item.price} ﷼",
                  style: CustomTextStyle.kTextStyleF12.copyWith(
                    color: AppColors.primaryBlue,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              buildQuantityButton(
                icon: Icons.remove,
                onTap: () {
                  context.read<CartCubit>().removeItem(item.uniqueKey);
                },
                color: AppColors.grey.withValues(alpha: 0.1),
                iconColor: AppColors.black,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Text(
                  "$quantity",
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              buildQuantityButton(
                icon: Icons.add,
                onTap: () {
                  context.read<CartCubit>().addItem(item);
                },
                color: AppColors.primaryBlue,
                iconColor: AppColors.white,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
