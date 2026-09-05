import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:geocoding/geocoding.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/extensions/date_extensions.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/auctions/data/models/auction_model.dart';
import 'package:taskora/features/favorites/presentation/cubits/favorites_cubit.dart';
import 'package:taskora/features/favorites/presentation/cubits/favorites_state.dart';
import 'package:taskora/generated/assets.dart';

class AuctionGridItem extends StatefulWidget {
  const AuctionGridItem({required this.auction, this.onReturn, super.key});

  final AuctionModel auction;
  // Called after returning from the auction details screen (e.g. a
  // successful buy-now/bid), so the parent grid can refetch and show the
  // auction's up-to-date status instead of the stale one it was built with.
  final VoidCallback? onReturn;

  @override
  State<AuctionGridItem> createState() => _AuctionGridItemState();
}

class _AuctionGridItemState extends State<AuctionGridItem> {
  static final Map<String, String> _cityCache = {};

  Timer? _timer;
  late Duration _remainingTime;
  String? _cachedCityName;
  bool _isGeocoding = false;

  @override
  void initState() {
    super.initState();
    _remainingTime = _calculateRemainingTime();
    _startTimer();
    _loadCityName();
  }

  bool get _isUpcoming {
    if (widget.auction.isPurchased) return false;
    final status = widget.auction.status
        .toLowerCase()
        .replaceAll('-', '_')
        .trim();
    if (status == 'scheduled' ||
        status == 'upcoming' ||
        status == 'soon' ||
        status == 'قريباً' ||
        status == 'قادم' ||
        status == 'under_revision' ||
        status == 'under-revision' ||
        status == 'under revision') {
      return true;
    }
    final start = widget.auction.startDateTime ?? widget.auction.date;
    return DateTime.now().isBefore(start);
  }

  Duration _calculateRemainingTime() {
    if (widget.auction.isPurchased) return Duration.zero;
    final now = DateTime.now();
    if (_isUpcoming) {
      final start = widget.auction.startDateTime ?? widget.auction.date;
      final diff = start.difference(now);
      return diff.isNegative ? Duration.zero : diff;
    } else {
      if (widget.auction.endDateTime != null) {
        final diff = widget.auction.endDateTime!.difference(now);
        return diff.isNegative ? Duration.zero : diff;
      }
      return widget.auction.countdown;
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _remainingTime = _calculateRemainingTime();
          if (!_isUpcoming && _remainingTime == Duration.zero) {
            _timer?.cancel();
          }
        });
      }
    });
  }

  @override
  void didUpdateWidget(covariant AuctionGridItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.auction.endDateTime != widget.auction.endDateTime ||
        oldWidget.auction.countdown != widget.auction.countdown ||
        oldWidget.auction.startDateTime != widget.auction.startDateTime ||
        oldWidget.auction.isPurchased != widget.auction.isPurchased) {
      _timer?.cancel();
      _remainingTime = _calculateRemainingTime();
      _startTimer();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _loadCityName() async {
    final loc = widget.auction.originalProduct?.location;
    if (loc == null || loc.lat == null || loc.long == null) return;

    final latStr = loc.lat!.trim();
    final longStr = loc.long!.trim();
    if (latStr.isEmpty || longStr.isEmpty) return;

    final cacheKey = '$latStr,$longStr';
    if (_cityCache.containsKey(cacheKey)) {
      if (mounted) {
        setState(() {
          _cachedCityName = _cityCache[cacheKey];
        });
      }
      return;
    }

    if (mounted) {
      setState(() {
        _isGeocoding = true;
      });
    }

    try {
      final lat = double.tryParse(latStr);
      final long = double.tryParse(longStr);
      if (lat != null && long != null) {
        final placemarks = await placemarkFromCoordinates(
          lat,
          long,
        ).timeout(const Duration(seconds: 3));
        if (placemarks.isNotEmpty) {
          final place = placemarks.first;
          final city =
              place.locality ??
              place.administrativeArea ??
              place.subAdministrativeArea ??
              '';
          if (city.isNotEmpty) {
            _cityCache[cacheKey] = city;
            if (mounted) {
              setState(() {
                _cachedCityName = city;
                _isGeocoding = false;
              });
            }
            return;
          }
        }
      }
    } catch (e) {
      debugPrint('Geocoding error for ($latStr, $longStr): $e');
    }

    if (mounted) {
      setState(() {
        _isGeocoding = false;
      });
    }
  }

  Future<void> _navigateToDetails() async {
    await context.pushNamed(
      Routes.auctionDetails,
      arguments: widget.auction,
    );
    widget.onReturn?.call();
  }

  void _viewLocationOnMap() {
    final loc = widget.auction.originalProduct?.location;
    if (loc == null) return;
    final lat = double.tryParse(loc.lat ?? '');
    final lng = double.tryParse(loc.long ?? '');

    if (lat == null || lng == null) return;

    context.pushNamed(
      Routes.viewLocationOnMap,
      arguments: {
        'lat': lat,
        'lng': lng,
        'address': _cachedCityName ?? '',
      },
    );
  }

  String _formatDate(String? dateString) {
    if (dateString == null) return '';
    try {
      final date = DateTime.parse(dateString);
      return date.stringFormat(DateFormatType.timeAgo);
    } catch (e) {
      return dateString;
    }
  }

  String _formatCountdown(Duration countdown) {
    if (countdown.isNegative || countdown.inSeconds <= 0) {
      return "00:00:00";
    }
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    final days = countdown.inDays;
    final hours = countdown.inHours.remainder(24);
    final minutes = countdown.inMinutes.remainder(60);
    final seconds = countdown.inSeconds.remainder(60);

    if (days > 0) {
      return isArabic
          ? "$days يوم و ${twoDigits(hours)}:${twoDigits(minutes)}:${twoDigits(seconds)}"
          : "${days}d ${twoDigits(hours)}:${twoDigits(minutes)}:${twoDigits(seconds)}";
    }
    return "${twoDigits(hours)}:${twoDigits(minutes)}:${twoDigits(seconds)}";
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, state) {
        final isLiked = context.read<FavoritesCubit>().isAuctionFavorite(
          int.tryParse(widget.auction.id),
        );
        return ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: width * 0.65,
            maxHeight: 260.h,
          ),
          child: GestureDetector(
            onTap: _navigateToDetails,
            child: Container(
              width: width * 0.65,
              height: 260.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: AppColors.white,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.black.withValues(alpha: 0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    height: 110.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(12.r),
                        topRight: Radius.circular(12.r),
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: ClipRRect(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(12.r),
                              topRight: Radius.circular(12.r),
                            ),
                            child: widget.auction.imageUrl.startsWith('http')
                                ? CachedNetworkImage(
                                    imageUrl: widget.auction.imageUrl,
                                    fit: BoxFit.cover,
                                    placeholder: (context, url) => ColoredBox(
                                      color: AppColors.grey.shade200,
                                      child: const Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                    ),
                                    errorWidget: (context, url, error) =>
                                        ColoredBox(
                                          color: AppColors.grey.shade200,
                                          child: const Icon(Icons.error),
                                        ),
                                  )
                                : Image.asset(
                                    widget.auction.imageUrl,
                                    fit: BoxFit.cover,
                                  ),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(12.r),
                              topRight: Radius.circular(12.r),
                            ),
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                                AppColors.black.withValues(alpha: 0.3),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          left: 10.w,
                          bottom: 10.h,
                          child: GestureDetector(
                            onTap: () {
                              if (widget.auction.originalProduct != null) {
                                context
                                    .read<FavoritesCubit>()
                                    .toggleAuctionFavorite(
                                      widget.auction.originalProduct!,
                                    );
                              }
                            },
                            child: SvgPicture.asset(
                              isLiked
                                  ? Assets.svgsActiveHeart
                                  : Assets.svgsInactiveHeart,
                              width: 25.w,
                              height: 25.h,
                            ),
                          ),
                        ),
                        Positioned(
                          top: 8.h,
                          right: 8.w,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 3.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primaryBlue,
                              borderRadius: BorderRadius.circular(10.r),
                              border: Border.all(
                                color: AppColors.primaryBlue,
                              ),
                            ),
                            child: Text(
                              context.localizeAuctionStatus(
                                widget.auction.status,
                              ),
                              style: CustomTextStyle.kTextStyleF10.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 6.h,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Flexible(
                            child: Text(
                              widget.auction.title,
                              style: CustomTextStyle.kTextStyleF11.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          /*SizedBox(height: 2.h),
                          Flexible(
                            child: Text(
                              widget.auction.description,
                              style: CustomTextStyle.kTextStyleF8.copyWith(
                                fontWeight: Dimensions.w400Regular,
                                color: AppColors.grey,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),*/
                          const Spacer(),

                          // Location + Date/Time Row
                          Row(
                            children: [
                              // Location
                              if (widget.auction.originalProduct?.location !=
                                      null &&
                                  widget
                                          .auction
                                          .originalProduct!
                                          .location!
                                          .lat !=
                                      null &&
                                  widget
                                          .auction
                                          .originalProduct!
                                          .location!
                                          .long !=
                                      null &&
                                  widget.auction.originalProduct!.location!.lat!
                                      .trim()
                                      .isNotEmpty &&
                                  widget
                                      .auction
                                      .originalProduct!
                                      .location!
                                      .long!
                                      .trim()
                                      .isNotEmpty)
                                Expanded(
                                  child: GestureDetector(
                                    onTap: _viewLocationOnMap,
                                    behavior: HitTestBehavior.opaque,
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SvgPicture.asset(
                                          Assets.svgsLocation,
                                          width: 10.w,
                                          height: 12.h,
                                          colorFilter: const ColorFilter.mode(
                                            AppColors.primaryBlue,
                                            BlendMode.srcIn,
                                          ),
                                        ),
                                        SizedBox(width: 4.w),
                                        Flexible(
                                          child: Text(
                                            _cachedCityName ??
                                                (_isGeocoding
                                                    ? '...'
                                                    : context
                                                          .tr
                                                          .address_location),
                                            style: CustomTextStyle.kTextStyleF9
                                                .copyWith(
                                                  color:
                                                      AppColors.grey.shade600,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              else
                                const SizedBox.shrink(),

                              SizedBox(width: 4.w),

                              // Date/Time
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SvgPicture.asset(
                                    Assets.svgsTime,
                                    width: 10.w,
                                    height: 10.h,
                                    colorFilter: ColorFilter.mode(
                                      AppColors.grey.shade500,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                  SizedBox(width: 4.w),
                                  Text(
                                    _formatDate(
                                      widget.auction.originalProduct?.created_at,
                                    ),
                                    style: CustomTextStyle.kTextStyleF9
                                        .copyWith(
                                          color: AppColors.grey.shade500,
                                        ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          SizedBox(height: 4.h),

                          Row(
                            children: [
                              Expanded(
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        widget.auction.priceAfterDiscount,
                                        style: CustomTextStyle.kTextStyleF11
                                            .copyWith(
                                              fontWeight: FontWeight.bold,
                                              color: AppColors.primaryBlue,
                                            ),
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 5.w),
                              Text(
                                "${context.tr.bids}: ${widget.auction.bidsCount}",
                                style: CustomTextStyle.kTextStyleF9.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 2.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              /*Flexible(
                                child: Text(
                                  "${context.tr.start_price}: ${widget.auction.priceBeforeDiscount}",
                                  style: CustomTextStyle.kTextStyleF8.copyWith(
                                    color: AppColors.grey.shade600,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ),
                              SizedBox(width: 4.w),*/
                              Flexible(
                                child: Text(
                                  "${context.tr.minimum_increase}: ${widget.auction.minimumIncrease != null ? 'رس ${widget.auction.minimumIncrease}' : '—'}",
                                  style: CustomTextStyle.kTextStyleF8.copyWith(
                                    color: AppColors.grey.shade600,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 2.h),
                          Row(
                            children: [
                              Text(
                                context.tr.highest_bidder,
                                style: CustomTextStyle.kTextStyleF8.copyWith(
                                  color: AppColors.grey,
                                ),
                              ),
                              SizedBox(width: 2.w),
                              Expanded(
                                child: Text(
                                  widget.auction.highestBidName,
                                  style: CustomTextStyle.kTextStyleF8.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primaryBlue,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 2.h),
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  _isUpcoming
                                      ? context.tr.time_remaining_to_start
                                      : context.tr.auction_ends,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: CustomTextStyle.kTextStyleF9.copyWith(
                                    color: AppColors.grey,
                                  ),
                                ),
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                _formatCountdown(_remainingTime),
                                style: CustomTextStyle.kTextStyleF10.copyWith(
                                  color: AppColors.error,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(8.r),
                    child: GestureDetector(
                      onTap: _navigateToDetails,
                      child: Container(
                        height: 26.h,
                        width: double.infinity,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.primaryBlue,
                          borderRadius: BorderRadius.circular(5.r),
                        ),
                        child: Text(
                          context.tr.follow_the_auction,
                          style: CustomTextStyle.kTextStyleF10.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
