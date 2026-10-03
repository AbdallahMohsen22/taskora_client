import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/auctions/data/models/product_to_auction_mapper.dart';
import 'package:taskora/features/auctions/presentation/cubits/my_auctions_cubit.dart';
import 'package:taskora/features/auctions/presentation/cubits/my_auctions_state.dart';
import 'package:taskora/features/auctions/presentation/widgets/auction_list_item.dart';
import 'package:taskora/features/favorites/presentation/cubits/favorites_cubit.dart';

class MyAuctionsView extends StatelessWidget {
  const MyAuctionsView({super.key});

  @override
  Widget build(BuildContext context) {
    // MyAuctionsCubit is provided by the router.
    // We only need to provide FavoritesCubit for AuctionListItem.
    return BlocProvider.value(
      value: di<FavoritesCubit>(),
      child: const _MyAuctionsContent(),
    );
  }
}

class _MyAuctionsContent extends StatefulWidget {
  const _MyAuctionsContent();

  @override
  State<_MyAuctionsContent> createState() => _MyAuctionsContentState();
}

class _MyAuctionsContentState extends State<_MyAuctionsContent> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      final cubit = MyAuctionsCubit.get(context);
      cubit.loadMyAuctions();
    }
  }

  Future<void> _onRefresh() async {
    await MyAuctionsCubit.get(context).loadMyAuctions(refresh: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.grey.shade100,
      appBar: _buildAppBar(context),
      body: BlocBuilder<MyAuctionsCubit, MyAuctionsState>(
        builder: (context, state) {
          return state.when(
            initial: () => const _LoadingShimmer(),
            loading: () => const _LoadingShimmer(),
            empty: () => _EmptyState(onRefresh: _onRefresh),
            error: (message) => _ErrorState(
              message: message,
              onRetry: () =>
                  MyAuctionsCubit.get(context).loadMyAuctions(refresh: true),
            ),
            success: (auctionsData) {
              final products = auctionsData.data ?? [];
              return RefreshIndicator(
                onRefresh: _onRefresh,
                color: AppColors.primaryBlue,
                child: ListView.builder(
                  controller: _scrollController,
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 16.h,
                  ),
                  itemCount:
                      products.length +
                      (MyAuctionsCubit.get(context).hasMore ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == products.length) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    final product = products[index];
                    final auctionModel = product.toAuctionModel();
                    return AuctionListItem(
                      auction: auctionModel,
                      onReturn: () => MyAuctionsCubit.get(context)
                          .loadMyAuctions(refresh: true),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: AppColors.primaryBlue,
      surfaceTintColor: Colors.transparent,
      leading: IconButton(
        onPressed: () => Navigator.of(context).pop(),
        icon: Icon(
          Icons.arrow_back_ios_new_rounded,
          color: Colors.white,
          size: 20.sp,
        ),
      ),
      title: Text(
        context.tr.myAuctions,
        style: CustomTextStyle.kTextStyleF16.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w700,
        ),
      ),
      centerTitle: true,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primaryBlue, Color(0xFF1565C0)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Loading shimmer placeholder
// ---------------------------------------------------------------------------
class _LoadingShimmer extends StatelessWidget {
  const _LoadingShimmer();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      itemCount: 5,
      itemBuilder: (context, index) => Padding(
        padding: EdgeInsets.only(bottom: 16.h),
        child: _ShimmerCard(),
      ),
    );
  }
}

class _ShimmerCard extends StatefulWidget {
  @override
  State<_ShimmerCard> createState() => _ShimmerCardState();
}

class _ShimmerCardState extends State<_ShimmerCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0.3, end: 0.7).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (_, __) {
        final shimmerColor = AppColors.grey.shade300
            .withValues(alpha: _animation.value + 0.3);
        return Container(
          height: 160.h,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [
              BoxShadow(
                color: AppColors.black.withValues(alpha: 0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 160.w,
                height: 160.h,
                decoration: BoxDecoration(
                  color: shimmerColor,
                  borderRadius: BorderRadiusDirectional.only(
                    topStart: Radius.circular(12.r),
                    bottomStart: Radius.circular(12.r),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(12.r),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 14.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: shimmerColor,
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Container(
                        height: 10.h,
                        width: 120.w,
                        decoration: BoxDecoration(
                          color: shimmerColor,
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        height: 10.h,
                        width: 80.w,
                        decoration: BoxDecoration(
                          color: shimmerColor,
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Container(
                        height: 26.h,
                        decoration: BoxDecoration(
                          color: shimmerColor,
                          borderRadius: BorderRadius.circular(5.r),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Empty state
// ---------------------------------------------------------------------------
class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.onRefresh});

  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100.w,
              height: 100.w,
              decoration: BoxDecoration(
                color: AppColors.primaryBlue.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.gavel_rounded,
                size: 48.sp,
                color: AppColors.primaryBlue.withValues(alpha: 0.5),
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              context.tr.myAuctions,
              style: CustomTextStyle.kTextStyleF16.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.secondaryBlack,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              isAr ? 'لا توجد مزادات بعد' : 'No auctions found yet',
              style: CustomTextStyle.kTextStyleF13.copyWith(
                color: AppColors.grey.shade500,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            OutlinedButton.icon(
              onPressed: onRefresh,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(isAr ? 'تحديث' : 'Refresh'),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Error state
// ---------------------------------------------------------------------------
class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100.w,
              height: 100.w,
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.wifi_off_rounded,
                size: 48.sp,
                color: AppColors.error.withValues(alpha: 0.5),
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              context.tr.errorHandler_genericError,
              style: CustomTextStyle.kTextStyleF16.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.secondaryBlack,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              message,
              style: CustomTextStyle.kTextStyleF12.copyWith(
                color: AppColors.grey.shade500,
              ),
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 24.h),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded, color: Colors.white),
              label: Text(isAr ? 'إعادة المحاولة' : 'Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
