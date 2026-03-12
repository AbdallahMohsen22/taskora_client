import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/helpers/location_provider.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:taskora/features/cart/presentation/widgets/card_item_widget.dart';
import 'package:taskora/features/main/home/presentation/widgets/carousel_service_widget.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/features/booking/data/models/booking_data.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_state.dart';
import 'package:taskora/generated/l10n.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            final itemKeys = state.items.keys.toList();

            return CustomScrollView(
              slivers: [
                CustomSliverAppBar(
                  locationFuture: LocationProvider.getLocation(),
                  currentTab: Tabs.home,
                ),
                SliverToBoxAdapter(child: hGap20),

                if (itemKeys.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.shopping_cart_outlined,
                            size: 80.sp,
                            color: AppColors.grey.withValues(alpha: 0.3),
                          ),
                          hGap20,
                          Text(
                            "السلة فارغة",
                            style: CustomTextStyle.kTextStyleF16.copyWith(
                              color: AppColors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else ...[
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final key = itemKeys[index];
                          final item = state.items[key]!;
                          final quantity = state.quantities[key] ?? 0;
                          return CartItemWidget(
                            item: item,
                            quantity: quantity,
                          );
                        },
                        childCount: itemKeys.length,
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(child: hGap20),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Container(
                        padding: EdgeInsets.all(16.r),
                        decoration: BoxDecoration(
                          color: AppColors.grey.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Column(
                          children: [
                            _buildPriceRow(
                              "المجموع",
                              "${state.totalPrice.toStringAsFixed(2)} ﷼",
                              isTotal: true,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(child: hGap20),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(double.infinity, 54.h),
                          backgroundColor: AppColors.primaryBlue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        onPressed: () {
                          if (itemKeys.isEmpty) return;

                          final isGuest = context.read<UserCubit>().isGuest;
                          if (isGuest) {
                            _showLoginRequiredDialog(context);
                            return;
                          }

                          // Map all items to BookingItems
                          final List<BookingItem> bookingItems = [];
                          for (final key in itemKeys) {
                            final item = state.items[key]!;
                            final serviceId = item.id ?? 1; // Fallback to 1 if ID is null
                            final itemType =
                                (item.price == '0' || item.price.isEmpty)
                                    ? 'technician-pricing'
                                    : 'pre-priced';
                            bookingItems.add(
                              BookingItem(
                                serviceId: serviceId,
                                itemNumber: state.quantities[key]!.toString(),
                                type: itemType,
                              ),
                            );
                          }

                          if (bookingItems.isEmpty) return;

                          final firstBookingItem = bookingItems.first;

                          final bookingData = BookingData(
                            serviceId: firstBookingItem.serviceId,
                            itemNumber: firstBookingItem.itemNumber,
                            type: firstBookingItem.type,
                            nearestBranchId: 1, // Default branch ID for now
                            items: bookingItems,
                          );

                          context.pushNamed(
                            Routes.firstStepBooking,
                            arguments: bookingData,
                          );
                        },
                        child: Text(
                          "اتمام الطلب",
                          style: CustomTextStyle.kTextStyleF16.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
                SliverToBoxAdapter(child: hGap30),
                const SliverToBoxAdapter(child: CarouselServiceWidget()),
                SliverToBoxAdapter(child: hGap30),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildPriceRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: CustomTextStyle.kTextStyleF14.copyWith(
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w400,
            color: isTotal ? AppColors.black : AppColors.grey,
          ),
        ),
        Text(
          value,
          style: CustomTextStyle.kTextStyleF14.copyWith(
            fontWeight: FontWeight.bold,
            color: isTotal ? AppColors.primaryBlue : AppColors.black,
          ),
        ),
      ],
    );
  }

  void _showLoginRequiredDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.tr.loginNow),
        content: Text(context.tr.pleaseLoginToContinue),
        actions: [
          TextButton(
            onPressed: () => context.pop(null),
            child: Text(context.tr.common_no),
          ),
          TextButton(
            onPressed: () {
              context.pop(null);
              context.pushNamedAndRemoveUntil(
                Routes.login,
                predicate: (route) => false,
              );
            },
            child: Text(context.tr.common_yes),
          ),
        ],
      ),
    );
  }
}
