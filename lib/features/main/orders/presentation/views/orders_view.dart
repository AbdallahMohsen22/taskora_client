import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/helpers/location_provider.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/core/shared/widgets/guest_placeholder.dart';
import 'package:taskora/features/main/orders/presentation/cubits/orders_cubit.dart';
import 'package:taskora/features/main/orders/presentation/cubits/orders_state.dart';
import 'package:taskora/features/main/orders/presentation/widgets/orders_list.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_state.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/generated/l10n.dart';

class OrdersView extends StatelessWidget {
  const OrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocBuilder<UserCubit, UserState>(
          builder: (context, userState) {
            return userState.maybeWhen(
              loaded: (user) => BlocBuilder<OrdersCubit, OrdersState>(
                builder: (context, state) {
                  return RefreshIndicator(
                    onRefresh: () async {
                      await context.read<OrdersCubit>().loadOrders();
                    },
                    child: CustomScrollView(
                      slivers: [
                        CustomSliverAppBar(
                          locationFuture: LocationProvider.getLocation(),
                          currentTab: Tabs.requests,
                        ),
                        SliverPadding(
                          padding: EdgeInsetsGeometry.symmetric(
                            horizontal: Dimensions.p16.w,
                            vertical: Dimensions.p16.h,
                          ),
                          sliver: state.when(
                            initial: () => const SliverToBoxAdapter(
                              child: SizedBox.shrink(),
                            ),
                            loading: () => const SliverToBoxAdapter(
                              child: Center(
                                child: CircularProgressIndicator(),
                              ),
                            ),
                            success: (ordersData, isLoadingMore) {
                              final orders = ordersData.data ?? [];
                              final hasNextPage =
                                  ordersData.nextPageUrl != null;

                              return OrdersList(
                                orders: orders,
                                hasNextPage: hasNextPage && !isLoadingMore,
                              );
                            },
                            empty: () => const SliverToBoxAdapter(
                              child: Center(
                                child: Text('No orders found'),
                              ),
                            ),
                            error: (message) => SliverToBoxAdapter(
                              child: Center(
                                child: Column(
                                  children: [
                                    Text(message),
                                    ElevatedButton(
                                      onPressed: () {
                                        context
                                            .read<OrdersCubit>()
                                            .loadOrders();
                                      },
                                      child: const Text('Retry'),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              orElse: () => CustomScrollView(
                slivers: [
                  CustomSliverAppBar(
                    locationFuture: LocationProvider.getLocation(),
                    currentTab: Tabs.requests,
                  ),
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: GuestPlaceholder(
                      message: context.tr.pleaseLoginToViewOrders,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
