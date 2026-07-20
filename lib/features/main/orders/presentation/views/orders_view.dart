import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/main/orders/presentation/cubits/orders_cubit.dart';
import 'package:taskora/features/main/orders/presentation/cubits/orders_state.dart';
import 'package:taskora/features/main/orders/presentation/widgets/orders_list.dart';

class OrdersView extends StatefulWidget {
  const OrdersView({super.key});

  @override
  State<OrdersView> createState() => _OrdersViewState();
}

class _OrdersViewState extends State<OrdersView> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocBuilder<OrdersCubit, OrdersState>(
          builder: (context, state) {
            return RefreshIndicator(
              onRefresh: () async {
                await context.read<OrdersCubit>().loadOrders();
              },
              child: CustomScrollView(
                slivers: [
                  CustomSliverAppBar(
                    currentTab: Tabs.requests,
                    searchController: _searchController,
                    onSearchChanged: (query) {
                      setState(() {});
                    },
                    onSearchClear: () {
                      setState(() {});
                    },
                  ),
                  SliverPadding(
                    padding: EdgeInsets.symmetric(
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
                        final searchQuery = _searchController.text
                            .toLowerCase()
                            .trim();
                        final originalOrders = ordersData.data ?? [];
                        final filteredOrders = originalOrders.where((order) {
                          if (searchQuery.isEmpty) return true;

                          final orderIdStr = order.id?.toString() ?? '';
                          final orderNumStr =
                              order.orderNumber?.toString() ?? '';
                          final serviceNameAr =
                              order.service?.nameAr?.toLowerCase() ?? '';
                          final serviceNameEn =
                              order.service?.nameEn?.toLowerCase() ?? '';
                          final type = order.type?.toLowerCase() ?? '';
                          final status = order.status?.toLowerCase() ?? '';

                          return orderIdStr.contains(searchQuery) ||
                              orderNumStr.contains(searchQuery) ||
                              serviceNameAr.contains(searchQuery) ||
                              serviceNameEn.contains(searchQuery) ||
                              type.contains(searchQuery) ||
                              status.contains(searchQuery);
                        }).toList();

                        if (filteredOrders.isEmpty && searchQuery.isNotEmpty) {
                          return const SliverToBoxAdapter(
                            child: Center(
                              child: Padding(
                                padding: EdgeInsets.all(32.0),
                                child: Text(
                                  'No matching orders found',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }

                        final hasNextPage = ordersData.nextPageUrl != null;

                        return OrdersList(
                          orders: filteredOrders,
                          hasNextPage:
                              hasNextPage &&
                              !isLoadingMore &&
                              searchQuery.isEmpty,
                          isSearching: searchQuery.isNotEmpty,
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
                                  context.read<OrdersCubit>().loadOrders();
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
      ),
    );
  }
}
