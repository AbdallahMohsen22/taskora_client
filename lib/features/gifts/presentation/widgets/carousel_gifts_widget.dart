import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:taskora/core/constants/api_constants.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/features/gifts/presentation/cubits/gift_cards_cubit.dart';
import 'package:taskora/features/gifts/presentation/cubits/gift_cards_state.dart';
import 'package:taskora/features/main/home/presentation/widgets/build_fallback_image.dart';

class CarouselGiftsWidget extends StatefulWidget {
  const CarouselGiftsWidget({super.key});

  @override
  State<CarouselGiftsWidget> createState() => _CarouselGiftsWidgetState();
}

class _CarouselGiftsWidgetState extends State<CarouselGiftsWidget> {
  int activeIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200.h, // Fixed height for the entire widget
      child: BlocProvider(
        create: (context) => di<GiftCardsCubit>()..getGiftCards(),
        child: BlocBuilder<GiftCardsCubit, GiftCardsState>(
          builder: (context, state) {
            return switch (state) {
              GiftCardsLoading() => _buildLoadingWidget(),
              GiftCardsSuccess() => _buildCarousel(state.giftCards),
              GiftCardsError() => _buildErrorWidget(state.message),
              GiftCardsEmpty() => _buildEmptyWidget(),
              GiftCardsInitial() => _buildLoadingWidget(),
            };
          },
        ),
      ),
    );
  }

  Widget _buildLoadingWidget() {
    return Column(
      children: [
        Container(
          height: 160.h,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            color: AppColors.grey.withValues(alpha: 0.3),
          ),
          child: const Center(
            child: CircularProgressIndicator(),
          ),
        ),
        SizedBox(height: 12.h),
        Container(
          height: 8.h,
          width: 16.w,
          decoration: BoxDecoration(
            color: AppColors.grey.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(4.r),
          ),
        ),
      ],
    );
  }

  Widget _buildErrorWidget(String message) {
    return Column(
      children: [
        Container(
          height: 160.h,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            color: AppColors.grey.withValues(alpha: 0.3),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  color: AppColors.grey,
                  size: 32.sp,
                ),
                SizedBox(height: 8.h),
                Text(
                  'Failed to load gift cards',
                  style: TextStyle(
                    color: AppColors.grey,
                    fontSize: 14.sp,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 12.h),
        Container(
          height: 8.h,
          width: 16.w,
          decoration: BoxDecoration(
            color: AppColors.grey.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(4.r),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyWidget() {
    return Column(
      children: [
        Container(
          height: 160.h,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            color: AppColors.grey.withValues(alpha: 0.3),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.card_giftcard_outlined,
                  color: AppColors.grey,
                  size: 32.sp,
                ),
                SizedBox(height: 8.h),
                Text(
                  'No gift cards available',
                  style: TextStyle(
                    color: AppColors.grey,
                    fontSize: 14.sp,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 12.h),
        Container(
          height: 8.h,
          width: 16.w,
          decoration: BoxDecoration(
            color: AppColors.grey.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(4.r),
          ),
        ),
      ],
    );
  }

  Widget _buildCarousel(List giftCards) {
    if (giftCards.isEmpty) {
      return _buildEmptyWidget();
    }

    return Column(
      children: [
        SizedBox(
          height: 160.h, // Fixed height for the carousel
          child: CarouselSlider.builder(
            itemCount: giftCards.length,
            options: CarouselOptions(
              viewportFraction: 0.92,
              height: 160.h,
              autoPlay: giftCards.length > 1,
              autoPlayInterval: const Duration(seconds: 5),
              onPageChanged: (index, reason) {
                setState(() => activeIndex = index);
              },
            ),
            itemBuilder: (context, index, realIndex) {
              final giftCard = giftCards[index];
              final imageUrl = giftCard.image != null
                  ? '${ApiConstants.imageUrl}${giftCard.image}'
                  : null;

              return ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: imageUrl != null
                    ? CachedNetworkImage(
                        imageUrl: imageUrl,
                        height: 160.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => BuildFallbackImage(
                          height: 160.h,
                          width: double.infinity,
                        ),
                        errorWidget: (context, url, error) =>
                            BuildFallbackImage(
                              height: 160.h,
                              width: double.infinity,
                            ),
                      )
                    : BuildFallbackImage(
                        height: 160.h,
                        width: double.infinity,
                      ),
              );
            },
          ),
        ),
        SizedBox(height: 12.h),
        AnimatedSmoothIndicator(
          activeIndex: activeIndex,
          count: giftCards.length,
          effect: ExpandingDotsEffect(
            dotHeight: 8.h,
            dotWidth: 16.w,
            activeDotColor: AppColors.primary,
            dotColor: AppColors.grey.withValues(alpha: 0.4),
          ),
        ),
      ],
    );
  }
}
