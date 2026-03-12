import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/extensions/localization_extension.dart';
import 'package:taskora/core/helpers/location_provider.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/ads/presentation/cubits/advertisements_cubit.dart';
import 'package:taskora/features/ads/presentation/cubits/advertisements_state.dart';
import 'package:taskora/features/ads/presentation/cubits/product_categories_cubit.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_state.dart';
import 'package:taskora/features/ads/presentation/widgets/ad_tab_button.dart';
import 'package:taskora/features/ads/presentation/widgets/ads_grid_view.dart';
import 'package:taskora/features/ads/presentation/widgets/ads_list_view.dart';
import 'package:taskora/features/listings/presentation/widgets/listing_filter_bottom_sheet.dart';
import 'package:taskora/features/listings/presentation/widgets/listing_type_layout_button.dart';
import 'package:taskora/generated/assets.dart';
import 'package:taskora/generated/l10n.dart';

class AdsView extends StatefulWidget {
  const AdsView({super.key});

  @override
  State<AdsView> createState() => _AdsViewState();
}

class _AdsViewState extends State<AdsView> with SingleTickerProviderStateMixin {
  StoreTabs selectedLayout = StoreTabs.list;
  ListingTypeTabs selectedTab = ListingTypeTabs.all;

  int? minPrice;
  int? maxPrice;
  int? categoryId;

  bool isLayoutSelected(StoreTabs tab) {
    return selectedLayout == tab;
  }

  bool isFilterSelected(ListingTypeTabs tab) {
    return selectedTab == tab;
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (bottomSheetContext) => MultiBlocProvider(
        providers: [
          BlocProvider.value(value: context.read<AdvertisementsCubit>()),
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
            context.read<AdvertisementsCubit>().loadAdvertisements(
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
            await context.read<AdvertisementsCubit>().loadAdvertisements(
              minPrice: minPrice,
              maxPrice: maxPrice,
              categoryId: categoryId,
            );
          },
          child: CustomScrollView(
            slivers: [
              CustomSliverAppBar(
                locationFuture: LocationProvider.getLocation(),
                currentTab: Tabs.ads,
              ),
              SliverToBoxAdapter(child: hGap20),
              SliverToBoxAdapter(
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedLayout = StoreTabs.list;
                        });
                      },
                      child: ListingTypeLayoutButton(
                        text: S.of(context).list,
                        selected: isLayoutSelected(StoreTabs.list),
                      ),
                    ),
                    wGap5,
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedLayout = StoreTabs.grid;
                        });
                      },
                      child: ListingTypeLayoutButton(
                        text: S.of(context).grid,
                        selected: isLayoutSelected(StoreTabs.grid),
                      ),
                    ),
                    const Spacer(),
                    Padding(
                      padding: EdgeInsets.all(8.r),
                      child: GestureDetector(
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
                    ),
                  ],
                ),
              ),
              SliverToBoxAdapter(child: hGap10),
              // SliverToBoxAdapter(
              //   child: Padding(
              //     padding: EdgeInsets.symmetric(horizontal: Dimensions.p16.w),
              //     child: Row(
              //       children: [
              //         AdTabButton(
              //           tab: ListingTypeTabs.all,
              //           selectedTab: selectedTab,
              //           text: context.tr.all,
              //           onTap: () {
              //             setState(() {
              //               selectedTab = ListingTypeTabs.all;
              //             });
              //           },
              //         ),
              //         wGap10,
              //         AdTabButton(
              //           tab: ListingTypeTabs.daily,
              //           selectedTab: selectedTab,
              //           text: context.tr.daily,
              //           onTap: () {
              //             setState(() {
              //               selectedTab = ListingTypeTabs.daily;
              //             });
              //           },
              //         ),
              //         wGap10,
              //         AdTabButton(
              //           tab: ListingTypeTabs.weekly,
              //           selectedTab: selectedTab,
              //           text: context.tr.weekly,
              //           onTap: () {
              //             setState(() {
              //               selectedTab = ListingTypeTabs.weekly;
              //             });
              //           },
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
              SliverToBoxAdapter(child: hGap8),
              BlocBuilder<AdvertisementsCubit, AdvertisementsState>(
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
                      success: (advertisementsData) {
                        return isLayoutSelected(StoreTabs.list)
                            ? AdsListView(
                                tab: selectedTab,
                                advertisements: advertisementsData.data ?? [],
                              )
                            : AdsGridView(
                                tab: selectedTab,
                                advertisements: advertisementsData.data ?? [],
                              );
                      },
                      empty: () => const SliverToBoxAdapter(
                        child: Center(
                          child: Text('No advertisements found'),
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
                                  context
                                      .read<AdvertisementsCubit>()
                                      .loadAdvertisements(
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

              SliverToBoxAdapter(child: hGap20),
            ],
          ),
        ),
      ),
      floatingActionButton: BlocBuilder<UserCubit, UserState>(
        builder: (context, state) {
          final isGuest = context.read<UserCubit>().isGuest;
          return FloatingActionButton(
            heroTag: 'ads',
            child: const Icon(Icons.add),
            onPressed: () {
              if (isGuest) {
                _showLoginRequiredDialog(context);
              } else {
                context.pushNamed(
                  Routes.addListing,
                  arguments: ListingType.advertisement,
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
