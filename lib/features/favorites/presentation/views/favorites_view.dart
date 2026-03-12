import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/ads/presentation/widgets/ad_list_item.dart';
import 'package:taskora/features/auctions/presentation/widgets/auction_list_item.dart';
import 'package:taskora/features/auctions/data/models/product_to_auction_mapper.dart';
import 'package:taskora/features/favorites/presentation/cubits/favorites_cubit.dart';
import 'package:taskora/features/favorites/presentation/cubits/favorites_state.dart';

import 'package:taskora/core/shared/widgets/guest_placeholder.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_state.dart';
import 'package:taskora/generated/l10n.dart';

class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserCubit, UserState>(
      builder: (context, userState) {
        return userState.maybeWhen(
          loaded: (user) => _buildFavoritesContent(context),
          orElse: () => Scaffold(
            appBar: AppBar(
              title: Text(context.tr.my_favorites),
              centerTitle: true,
            ),
            body: GuestPlaceholder(
              message: context.tr.pleaseLoginToViewFavorites,
            ),
          ),
        );
      },
    );
  }

  Widget _buildFavoritesContent(BuildContext context) {
    return BlocProvider.value(
      value: di<FavoritesCubit>()..loadFavorites(),
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                /// Custom AppBar area
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: Dimensions.p16.w),
                  child: Column(
                    children: [
                      hGap15,
                      Row(
                        children: [
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.arrow_back_ios_new),
                          ),
                          Text(
                            context.tr.my_favorites,
                            style: TextStyle(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryBlue,
                            ),
                          ),
                        ],
                      ),
                      hGap10,
                      TabBar(
                        labelColor: AppColors.primaryBlue,
                        unselectedLabelColor: AppColors.grey,
                        indicatorColor: AppColors.primaryBlue,
                        tabs: [
                          Tab(text: context.tr.advertisements),
                          Tab(text: context.tr.auctions),
                        ],
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: TabBarView(
                    children: [
                      _FavoriteAdsList(),
                      _FavoriteAuctionsList(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FavoriteAdsList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, state) {
        return state.when(
          initial: () => const SizedBox.shrink(),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (message) => Center(child: Text(message)),
          success: (ads, _) {
            if (ads.isEmpty) {
              return Center(child: Text(context.tr.No_results_found));
            }
            return ListView.builder(
              padding: EdgeInsets.all(Dimensions.p16.r),
              itemCount: ads.length,
              itemBuilder: (context, index) {
                return AdListItem(advertisement: ads[index]);
              },
            );
          },
        );
      },
    );
  }
}

class _FavoriteAuctionsList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, state) {
        return state.when(
          initial: () => const SizedBox.shrink(),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (message) => Center(child: Text(message)),
          success: (_, auctions) {
            if (auctions.isEmpty) {
              return Center(child: Text(context.tr.No_results_found));
            }
            return ListView.builder(
              padding: EdgeInsets.all(Dimensions.p16.r),
              itemCount: auctions.length,
              itemBuilder: (context, index) {
                return AuctionListItem(
                  auction: auctions[index].toAuctionModel(),
                );
              },
            );
          },
        );
      },
    );
  }
}
