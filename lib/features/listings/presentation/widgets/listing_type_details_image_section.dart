import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/features/ads/data/models/base_ad_model.dart';
import 'package:taskora/generated/assets.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/features/ads/data/models/get_all_advertisement_response_model.dart';
import 'package:taskora/features/auctions/data/models/get_all_auctions_response_model.dart' hide Image;
import 'package:taskora/features/favorites/presentation/cubits/favorites_cubit.dart';
import 'package:taskora/features/favorites/presentation/cubits/favorites_state.dart';

class ListingTypeDetailsImageSection extends StatefulWidget {
  const ListingTypeDetailsImageSection({
    required this.listingType,
    required this.images,
    this.baseAd,
    this.ad,
    this.auction,
    super.key,
  });

  final BaseAd? baseAd;
  final Advertisement? ad;
  final Product? auction;
  final ListingType listingType;
  final List<String> images;

  @override
  State<ListingTypeDetailsImageSection> createState() =>
      _ListingTypeDetailsImageSectionState();
}

class _ListingTypeDetailsImageSectionState
    extends State<ListingTypeDetailsImageSection> {
  int activeIndex = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) {
      return Container(
        width: double.infinity,
        height: 300.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          color: AppColors.grey.withValues(alpha: 0.1),
        ),
        child: const Icon(Icons.image_not_supported),
      );
    }

    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, state) {
        final isAd = widget.listingType == ListingType.advertisement;
        final isFavorite = isAd
            ? context.read<FavoritesCubit>().isAdFavorite(widget.ad?.id)
            : context.read<FavoritesCubit>().isAuctionFavorite(
                widget.auction?.id,
              );

        return Column(
          children: [
            Stack(
              children: [
                CarouselSlider.builder(
                  itemCount: widget.images.length,
                  options: CarouselOptions(
                    height: 300.h,
                    viewportFraction: 1,
                    autoPlay: widget.images.length > 1,
                    onPageChanged: (index, reason) {
                      setState(() {
                        activeIndex = index;
                      });
                    },
                  ),
                  itemBuilder: (context, index, realIndex) {
                    return Container(
                      width: double.infinity,
                      height: 300.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: CachedNetworkImage(
                        imageUrl: widget.images[index],
                        height: 300.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorWidget: (context, error, stackTrace) {
                          return Container(
                            height: 300.h,
                            width: double.infinity,
                            color: AppColors.grey.withValues(alpha: 0.1),
                            child: Center(
                              child: Image.asset(
                                'assets/images/logo.png',
                                height: 80.h,
                                width: 80.w,
                                fit: BoxFit.contain,
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
                Positioned(
                  top: 10.h,
                  right: 10.w,
                  child: GestureDetector(
                    onTap: () {
                      if (isAd && widget.ad != null) {
                        context.read<FavoritesCubit>().toggleAdFavorite(
                          widget.ad!,
                        );
                      } else if (!isAd && widget.auction != null) {
                        context.read<FavoritesCubit>().toggleAuctionFavorite(
                          widget.auction!,
                        );
                      }
                    },
                    child: Container(
                      padding: EdgeInsets.all(8.r),
                      decoration: BoxDecoration(
                        color: AppColors.white.withValues(alpha: 0.8),
                        shape: BoxShape.circle,
                      ),
                      child: SvgPicture.asset(
                        isFavorite
                            ? Assets.svgsActiveHeart
                            : Assets.svgsInactiveHeart,
                        height: 20.h,
                        width: 20.w,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (widget.images.length > 1) ...[
              SizedBox(height: 12.h),
              AnimatedSmoothIndicator(
                activeIndex: activeIndex,
                count: widget.images.length,
                effect: ExpandingDotsEffect(
                  dotHeight: 8.h,
                  dotWidth: 16.w,
                  activeDotColor: AppColors.primary,
                  dotColor: AppColors.grey.withValues(alpha: 0.4),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
