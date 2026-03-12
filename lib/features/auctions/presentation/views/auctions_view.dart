import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/helpers/location_provider.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/ads/presentation/cubits/product_categories_cubit.dart';
import 'package:taskora/features/auctions/presentation/cubits/auctions_cubit.dart';
import 'package:taskora/features/auctions/presentation/cubits/auctions_state.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_state.dart';
import 'package:taskora/features/auctions/presentation/widgets/auctions_grid_view.dart';
import 'package:taskora/features/auctions/presentation/widgets/auctions_list_view.dart';
import 'package:taskora/features/listings/presentation/widgets/listing_filter_bottom_sheet.dart';
import 'package:taskora/features/listings/presentation/widgets/listing_type_layout_button.dart';
import 'package:taskora/generated/assets.dart';
import 'package:taskora/generated/l10n.dart';

class AuctionsView extends StatefulWidget {
  const AuctionsView({super.key});

  @override
  State<AuctionsView> createState() => _AuctionsViewState();
}

class _AuctionsViewState extends State<AuctionsView> {
  StoreTabs selectedLayout = StoreTabs.list;
  AuctionTabs selectedTab = AuctionTabs.all;
  ListingTypeTabs selectedListingType = ListingTypeTabs.all;

  int? minPrice;
  int? maxPrice;
  int? categoryId;

  bool isLayoutSelected(StoreTabs tab) => selectedLayout == tab;

  bool isFilterSelected(AuctionTabs tab) => selectedTab == tab;

  bool isListingTypeSelected(ListingTypeTabs tab) => selectedListingType == tab;

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (bottomSheetContext) => MultiBlocProvider(
        providers: [
          BlocProvider.value(value: context.read<AuctionsCubit>()),
          BlocProvider(
            create: (context) =>
                di<ProductCategoriesCubit>()..getProductCategories(),
          ),
        ],
        child: ListingFilterBottomSheet(
          initialMinPrice: minPrice,
          initialMaxPrice: maxPrice,
          initialCategoryId: categoryId,
          onApply: (min, max, catId) {
            setState(() {
              minPrice = min;
              maxPrice = max;
              categoryId = catId;
            });
            context.read<AuctionsCubit>().loadAuctions(
              minPrice: minPrice,
              maxPrice: maxPrice,
              categoryId: categoryId,
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await context.read<AuctionsCubit>().loadAuctions(
              minPrice: minPrice,
              maxPrice: maxPrice,
              categoryId: categoryId,
            );
          },
          child: CustomScrollView(
            slivers: [
              CustomSliverAppBar(
                locationFuture: LocationProvider.getLocation(),
                currentTab: Tabs.auctions,
              ),
              SliverToBoxAdapter(child: hGap20),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: Dimensions.p8.w),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () =>
                            setState(() => selectedLayout = StoreTabs.list),
                        child: ListingTypeLayoutButton(
                          text: context.tr.list,
                          selected: isLayoutSelected(StoreTabs.list),
                        ),
                      ),
                      wGap5,
                      GestureDetector(
                        onTap: () =>
                            setState(() => selectedLayout = StoreTabs.grid),
                        child: ListingTypeLayoutButton(
                          text: context.tr.grid,
                          selected: isLayoutSelected(StoreTabs.grid),
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: _showFilterBottomSheet,
                        child: Container(
                          padding: EdgeInsets.all(8.r),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(color: AppColors.grey.shade200),
                          ),
                          child: SvgPicture.asset(Assets.svgsFilter),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(child: hGap20),
              // SliverToBoxAdapter(
              //   child: Padding(
              //     padding: EdgeInsets.symmetric(horizontal: Dimensions.p8.w),
              //     child: Row(
              //       children: [
              //         GestureDetector(
              //           onTap: () => setState(() {
              //             selectedListingType = ListingTypeTabs.all;
              //           }),
              //           child: ListingTypeLayoutButton(
              //             text: context.tr.all,
              //             selected: isListingTypeSelected(ListingTypeTabs.all),
              //           ),
              //         ),
              //         wGap5,
              //         GestureDetector(
              //           onTap: () => setState(() {
              //             selectedListingType = ListingTypeTabs.daily;
              //           }),
              //           child: ListingTypeLayoutButton(
              //             text: context.tr.daily,
              //             selected: isListingTypeSelected(
              //               ListingTypeTabs.daily,
              //             ),
              //           ),
              //         ),
              //         wGap5,
              //         GestureDetector(
              //           onTap: () => setState(() {
              //             selectedListingType = ListingTypeTabs.weekly;
              //           }),
              //           child: ListingTypeLayoutButton(
              //             text: context.tr.weekly,
              //             selected: isListingTypeSelected(
              //               ListingTypeTabs.weekly,
              //             ),
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
              SliverToBoxAdapter(child: hGap20),
              // SliverToBoxAdapter(
              //   child: Padding(
              //     padding: EdgeInsets.symmetric(horizontal: Dimensions.p16.w),
              //     child: Row(
              //       children: [
              //         AuctionTabButton(
              //           tab: AuctionTabs.all,
              //           selectedTab: selectedTab,
              //           text: context.tr.all,
              //           onTap: () {
              //             setState(() {
              //               selectedTab = AuctionTabs.all;
              //             });
              //           },
              //         ),
              //         wGap10,
              //         AuctionTabButton(
              //           tab: AuctionTabs.previousAuctions,
              //           selectedTab: selectedTab,
              //           text: context.tr.previous_auctions,
              //           onTap: () {
              //             setState(() {
              //               selectedTab = AuctionTabs.previousAuctions;
              //             });
              //           },
              //         ),
              //         wGap10,
              //         AuctionTabButton(
              //           tab: AuctionTabs.roamingAuctions,
              //           selectedTab: selectedTab,
              //           text: context.tr.roaming_auctions,
              //           onTap: () {
              //             setState(() {
              //               selectedTab = AuctionTabs.roamingAuctions;
              //             });
              //           },
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
              SliverToBoxAdapter(child: hGap8),
              BlocBuilder<AuctionsCubit, AuctionsState>(
                builder: (context, state) {
                  return SliverPadding(
                    padding: EdgeInsets.symmetric(
                      horizontal: Dimensions.p16.w,
                      vertical: Dimensions.p10.h,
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
                      success: (auctionsData) {
                        return isLayoutSelected(StoreTabs.list)
                            ? AuctionsListView(
                                tab: selectedTab,
                                auctions: auctionsData.data ?? [],
                              )
                            : AuctionsGridView(
                                tab: selectedTab,
                                auctions: auctionsData.data ?? [],
                              );
                      },
                      empty: () => const SliverToBoxAdapter(
                        child: Center(
                          child: Text('No auctions found'),
                        ),
                      ),
                      error: (message) => SliverToBoxAdapter(
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(message),
                              ElevatedButton(
                                onPressed: () {
                                  context.read<AuctionsCubit>().loadAuctions(
                                    minPrice: minPrice,
                                    maxPrice: maxPrice,
                                    categoryId: categoryId,
                                  );
                                },
                                child: const Text('Retry'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              // const SliverToBoxAdapter(
              //   child: CarouselServiceWidget(),
              // ),
              SliverToBoxAdapter(child: hGap20),
            ],
          ),
        ),
      ),
      floatingActionButton: BlocBuilder<UserCubit, UserState>(
        builder: (context, state) {
          final isGuest = context.read<UserCubit>().isGuest;
          return FloatingActionButton(
            heroTag: 'auctions',
            child: const Icon(Icons.add),
            onPressed: () {
              if (isGuest) {
                _showLoginRequiredDialog(context);
              } else {
                context.pushNamed(
                  Routes.addListing,
                  arguments: ListingType.auction,
                );
              }
            },
          );
        },
      ),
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
