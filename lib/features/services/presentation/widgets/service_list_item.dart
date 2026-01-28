import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/helpers/spacing.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/widgets/quantity_action_button.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/features/cart/presentation/cubits/cart_cubit.dart';

class ServiceListItem extends StatelessWidget {
  const ServiceListItem({
    required this.item,
    this.serviceId,
    super.key,
  });

  final Map<String, String> item;
  final int? serviceId;

  @override
  Widget build(BuildContext context) {
    final cartItem = CartItemModel(
      id: serviceId,
      title: item["title"]!,
      price: item["price"]!,
    );
    final key = cartItem.uniqueKey;

    return BlocBuilder<CartCubit, CartState>(
      builder: (context, state) {
        final quantity = state.quantities[key] ?? 0;

        return Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
          margin: EdgeInsets.only(bottom: 12.h),
          decoration: BoxDecoration(
            color: AppColors.grey.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        if (serviceId != null) {
                          context.pushNamed(
                            Routes.serviceDetails,
                            arguments: serviceId,
                          );
                        }
                      },
                      child: Text(
                        item["title"]!,
                        style: CustomTextStyle.kTextStyleF12.copyWith(
                          color: AppColors.black,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                  if (quantity > 0)
                    Row(
                      children: [
                        buildQuantityButton(
                          icon: Icons.remove,
                          onTap: () {
                            context.read<CartCubit>().removeItem(key);
                          },
                          color: AppColors.grey.withValues(alpha: 0.2),
                          iconColor: AppColors.black,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8.w),
                          child: Text(
                            "$quantity",
                            style: CustomTextStyle.kTextStyleF14.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.black,
                            ),
                          ),
                        ),
                        buildQuantityButton(
                          icon: Icons.add,
                          onTap: () {
                            context.read<CartCubit>().addItem(cartItem);
                          },
                          color: AppColors.primaryBlue,
                          iconColor: AppColors.white,
                        ),
                      ],
                    )
                  else
                    buildQuantityButton(
                      icon: Icons.add,
                      onTap: () {
                        context.read<CartCubit>().addItem(cartItem);
                      },
                      color: AppColors.primaryBlue,
                      iconColor: AppColors.white,
                    ),
                ],
              ),
              verticalSpace(20),
              Text(
                "${item["price"]} ﷼",
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
