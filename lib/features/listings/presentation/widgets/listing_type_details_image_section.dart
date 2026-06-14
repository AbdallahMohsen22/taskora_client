import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:share_plus/share_plus.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/features/ads/data/models/base_ad_model.dart';
import 'package:taskora/generated/assets.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/features/ads/data/models/get_all_advertisement_response_model.dart';
import 'package:taskora/features/auctions/data/models/get_all_auctions_response_model.dart';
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
  final CarouselSliderController _carouselController =
      CarouselSliderController();

  void _share() {
    final isAd = widget.listingType == ListingType.advertisement;
    final String text;
    if (isAd) {
      final title = widget.ad?.title ?? '';
      final desc = widget.ad?.shortDescription ?? '';
      text = '$title\n$desc';
    } else {
      final title = widget.auction?.title ?? '';
      final desc = widget.auction?.description ?? '';
      text = '$title\n$desc';
    }
    if (text.trim().isNotEmpty) {
      Share.share(text);
    }
  }

  void _goToPrevious() {
    _carouselController.previousPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  void _goToNext() {
    _carouselController.nextPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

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

        final hasMultipleImages = widget.images.length > 1;

        return Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14.r),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Image Carousel
                  CarouselSlider.builder(
                    carouselController: _carouselController,
                    itemCount: widget.images.length,
                    options: CarouselOptions(
                      height: 280.h,
                      viewportFraction: 1,
                      autoPlay: hasMultipleImages,
                      autoPlayInterval: const Duration(seconds: 4),
                      autoPlayAnimationDuration:
                          const Duration(milliseconds: 600),
                      autoPlayCurve: Curves.fastOutSlowIn,
                      enableInfiniteScroll: hasMultipleImages,
                      onPageChanged: (index, reason) {
                        setState(() {
                          activeIndex = index;
                        });
                      },
                    ),
                    itemBuilder: (context, index, realIndex) {
                      return GestureDetector(
                        onTap: () => _openFullScreenGallery(context, index),
                        child: CachedNetworkImage(
                          imageUrl: widget.images[index],
                          height: 280.h,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorWidget: (context, error, stackTrace) {
                            return Container(
                              height: 280.h,
                              width: double.infinity,
                              color: AppColors.grey.withValues(alpha: 0.1),
                              child: const Icon(Icons.image_not_supported),
                            );
                          },
                        ),
                      );
                    },
                  ),

                  // Gradient overlay at bottom for indicators
                  if (hasMultipleImages)
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 60.h,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.45),
                            ],
                          ),
                        ),
                      ),
                    ),

                  // Top-right action buttons (Share + Favorite)
                  PositionedDirectional(
                    top: 10.h,
                    end: 10.w,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Share Button
                        _ActionButton(
                          icon: Icons.share_rounded,
                          onTap: _share,
                        ),
                        SizedBox(width: 8.w),
                        // Favorite Button
                        GestureDetector(
                          onTap: () {
                            if (isAd && widget.ad != null) {
                              context.read<FavoritesCubit>().toggleAdFavorite(
                                widget.ad!,
                              );
                            } else if (!isAd && widget.auction != null) {
                              context
                                  .read<FavoritesCubit>()
                                  .toggleAuctionFavorite(
                                    widget.auction!,
                                  );
                            }
                          },
                          child: Container(
                            padding: EdgeInsets.all(8.r),
                            decoration: BoxDecoration(
                              color: AppColors.white.withValues(alpha: 0.9),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.12),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: SvgPicture.asset(
                              isFavorite
                                  ? Assets.svgsActiveHeart
                                  : Assets.svgsInactiveHeart,
                              height: 18.h,
                              width: 18.w,
                              colorFilter: ColorFilter.mode(
                                isFavorite
                                    ? Colors.red
                                    : AppColors.primaryBlue,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Left Arrow
                  if (hasMultipleImages)
                    PositionedDirectional(
                      start: 10.w,
                      child: _NavArrowButton(
                        icon: Icons.chevron_left_rounded,
                        onTap: _goToPrevious,
                      ),
                    ),

                  // Right Arrow
                  if (hasMultipleImages)
                    PositionedDirectional(
                      end: 10.w,
                      child: _NavArrowButton(
                        icon: Icons.chevron_right_rounded,
                        onTap: _goToNext,
                      ),
                    ),

                  // Image counter badge (top left)
                  if (hasMultipleImages)
                    PositionedDirectional(
                      top: 10.h,
                      start: 10.w,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          '${activeIndex + 1} / ${widget.images.length}',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                  // Page indicator dots at bottom center
                  if (hasMultipleImages)
                    Positioned(
                      bottom: 12.h,
                      child: AnimatedSmoothIndicator(
                        activeIndex: activeIndex,
                        count: widget.images.length,
                        effect: WormEffect(
                          dotHeight: 6.h,
                          dotWidth: 6.w,
                          activeDotColor: Colors.white,
                          dotColor: Colors.white.withValues(alpha: 0.45),
                          spacing: 5.w,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  void _openFullScreenGallery(BuildContext context, int initialIndex) {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.black87,
        pageBuilder: (context, animation, secondaryAnimation) {
          return _FullScreenGallery(
            images: widget.images,
            initialIndex: initialIndex,
          );
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(8.r),
        decoration: BoxDecoration(
          color: AppColors.white.withValues(alpha: 0.9),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: AppColors.primaryBlue,
          size: 18.h,
        ),
      ),
    );
  }
}

class _NavArrowButton extends StatelessWidget {
  const _NavArrowButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36.w,
        height: 36.h,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.85),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: AppColors.primaryBlue,
          size: 22.h,
        ),
      ),
    );
  }
}

/// Full-screen image gallery with swipe support
class _FullScreenGallery extends StatefulWidget {
  const _FullScreenGallery({
    required this.images,
    required this.initialIndex,
  });

  final List<String> images;
  final int initialIndex;

  @override
  State<_FullScreenGallery> createState() => _FullScreenGalleryState();
}

class _FullScreenGalleryState extends State<_FullScreenGallery> {
  late final PageController _pageController;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Page view of images
          PageView.builder(
            controller: _pageController,
            itemCount: widget.images.length,
            onPageChanged: (index) => setState(() => _currentIndex = index),
            itemBuilder: (context, index) {
              return InteractiveViewer(
                minScale: 1.0,
                maxScale: 4.0,
                child: Center(
                  child: CachedNetworkImage(
                    imageUrl: widget.images[index],
                    fit: BoxFit.contain,
                    errorWidget: (context, error, stackTrace) {
                      return const Icon(
                        Icons.image_not_supported,
                        color: Colors.white,
                      );
                    },
                  ),
                ),
              );
            },
          ),

          // Close button
          SafeArea(
            child: Padding(
              padding: EdgeInsets.all(12.r),
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Container(
                  padding: EdgeInsets.all(8.r),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.5),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.close_rounded,
                    color: Colors.white,
                    size: 22.h,
                  ),
                ),
              ),
            ),
          ),

          // Image counter
          if (widget.images.length > 1)
            Positioned(
              bottom: 30.h,
              left: 0,
              right: 0,
              child: Center(
                child: AnimatedSmoothIndicator(
                  activeIndex: _currentIndex,
                  count: widget.images.length,
                  effect: WormEffect(
                    dotHeight: 7.h,
                    dotWidth: 7.w,
                    activeDotColor: Colors.white,
                    dotColor: Colors.white.withValues(alpha: 0.4),
                    spacing: 6.w,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
