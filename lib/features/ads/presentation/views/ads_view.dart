import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/extensions/localization_extension.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/ads/presentation/cubits/advertisements_cubit.dart';
import 'package:taskora/features/ads/presentation/cubits/advertisements_state.dart';
import 'package:taskora/features/ads/presentation/widgets/ad_tab_button.dart';
import 'package:taskora/features/ads/presentation/widgets/ads_grid_view.dart';
import 'package:taskora/features/ads/presentation/widgets/ads_list_view.dart';
import 'package:taskora/features/listings/presentation/widgets/listing_filter_bottom_sheet.dart';
import 'package:taskora/features/main/home/presentation/cubits/categories_cubit.dart';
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

  late final TextEditingController _searchController;
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _scrollController = ScrollController()..addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 250) {
      context.read<AdvertisementsCubit>().loadMore();
    }
  }

  Future<void> _loadAds({bool showLoading = true}) {
    return context.read<AdvertisementsCubit>().loadAdvertisements(
      minPrice: minPrice,
      maxPrice: maxPrice,
      categoryId: categoryId,
      showLoading: showLoading,
    );
  }

  /// Pull-to-refresh: reload with the current filters, keeping the list
  /// on screen while the refresh spinner is shown.
  Future<void> _refreshAds() => _loadAds(showLoading: false);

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
                di<CategoriesCubit>()..getCategories(categoryType: 'ad'),
          ),
        ],
        child: ListingFilterBottomSheet(
          initialMinPrice: minPrice,
          initialMaxPrice: maxPrice,
          initialCategoryId: categoryId,
          onApply: (min, max, catId, _) {
            setState(() {
              minPrice = min;
              maxPrice = max;
              categoryId = catId;
            });
            _loadAds();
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
          onRefresh: _refreshAds,
          color: AppColors.primaryBlue,
          child: CustomScrollView(
            controller: _scrollController,
            // Allow pull-to-refresh even when the content is shorter than
            // the screen (loading, empty, error or only a few ads).
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              CustomSliverAppBar(
                currentTab: Tabs.ads,
                searchController: _searchController,
                onSearchChanged: (query) {
                  setState(() {});
                },
                onSearchClear: () {
                  setState(() {});
                },
              ),
              SliverToBoxAdapter(child: hGap5),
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
              //SliverToBoxAdapter(child: hGap5),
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
                      success: (advertisementsData, isLoadingMore) {
                        final searchQuery = _searchController.text
                            .toLowerCase()
                            .trim();
                        final originalAds = advertisementsData.data ?? [];
                        final filteredAds = originalAds.where((ad) {
                          if (searchQuery.isEmpty) return true;

                          final title = ad.title?.toLowerCase() ?? '';
                          final id = ad.id?.toString() ?? '';
                          final sku = ad.SKU?.toLowerCase() ?? '';
                          final description =
                              ad.description?.toLowerCase() ?? '';
                          final shortDescription =
                              ad.shortDescription?.toLowerCase() ?? '';
                          final categoryNameAr =
                              ad.category?.nameAr?.toLowerCase() ?? '';
                          final categoryNameEn =
                              ad.category?.nameEn?.toLowerCase() ?? '';

                          return title.contains(searchQuery) ||
                              id.contains(searchQuery) ||
                              sku.contains(searchQuery) ||
                              description.contains(searchQuery) ||
                              shortDescription.contains(searchQuery) ||
                              categoryNameAr.contains(searchQuery) ||
                              categoryNameEn.contains(searchQuery);
                        }).toList();

                        if (filteredAds.isEmpty && searchQuery.isNotEmpty) {
                          return const SliverToBoxAdapter(
                            child: Center(
                              child: Padding(
                                padding: EdgeInsets.all(32.0),
                                child: Text(
                                  'No matching advertisements found',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }

                        return isLayoutSelected(StoreTabs.list)
                            ? AdsListView(
                                tab: selectedTab,
                                advertisements: filteredAds,
                              )
                            : AdsGridView(
                                tab: selectedTab,
                                advertisements: filteredAds,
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
                                onPressed: _loadAds,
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

              // Bottom pagination spinner
              BlocBuilder<AdvertisementsCubit, AdvertisementsState>(
                builder: (context, state) {
                  final isLoadingMore = state.maybeWhen(
                    success: (_, loadingMore) => loadingMore,
                    orElse: () => false,
                  );
                  if (!isLoadingMore) {
                    return const SliverToBoxAdapter(child: SizedBox.shrink());
                  }
                  return const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  );
                },
              ),

              SliverToBoxAdapter(child: hGap20),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'ads',
        child: const Icon(Icons.add),
        onPressed: () {
          context.pushNamed(
            Routes.addListing,
            arguments: ListingType.advertisement,
          );
        },
      ),
    );
  }
}
