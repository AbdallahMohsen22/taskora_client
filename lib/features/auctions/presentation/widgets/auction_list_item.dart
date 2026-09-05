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
import 'package:taskora/features/auctions/data/models/auction_model.dart';
import 'package:taskora/features/favorites/presentation/cubits/favorites_cubit.dart';
import 'package:taskora/features/favorites/presentation/cubits/favorites_state.dart';
import 'package:taskora/generated/assets.dart';

class AuctionListItem extends StatefulWidget {
  const AuctionListItem({required this.auction, this.onReturn, super.key});

  final AuctionModel auction;
  // Called after returning from the auction details screen (e.g. a
  // successful buy-now/bid), so the parent list can refetch and show the
  // auction's up-to-date status instead of the stale one it was built with.
  final VoidCallback? onReturn;

  @override
  State<AuctionListItem> createState() => _AuctionListItemState();
}

class _AuctionListItemState extends State<AuctionListItem> {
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
  void didUpdateWidget(covariant AuctionListItem oldWidget) {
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
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, state) {
        final isLiked = context.read<FavoritesCubit>().isAuctionFavorite(
          int.tryParse(widget.auction.id),
        );
        return Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: GestureDetector(
            onTap: _navigateToDetails,
            child: Container(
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 160.w,
                    height: 160.h,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: ClipRRect(
                            borderRadius: BorderRadiusDirectional.only(
                              topStart: Radius.circular(12.r),
                              bottomStart: Radius.circular(12.r),
                            ),
                            child: widget.auction.imageUrl.startsWith('http')
                                ? CachedNetworkImage(
                                    imageUrl: widget.auction.imageUrl,
                                    fit: BoxFit.cover,
                                    fadeInDuration: Duration.zero,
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
                        PositionedDirectional(
                          top: 8.h,
                          start: 8.w,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              color: widget.auction.status == "جارى"
                                  ? AppColors.primary
                                  : AppColors.primaryBlue,
                              borderRadius: BorderRadius.circular(8.r),
                              border: widget.auction.status == "جارى"
                                  ? Border.all(
                                      color: AppColors.primaryBlue,
                                    )
                                  : null,
                            ),
                            child: Text(
                              context.localizeAuctionStatus(
                                widget.auction.status,
                              ),
                              style: CustomTextStyle.kTextStyleF9.copyWith(
                                color: AppColors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(8.r),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  widget.auction.title,
                                  style: CustomTextStyle.kTextStyleF12.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.black,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              GestureDetector(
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
                                  width: 18.w,
                                  height: 18.h,
                                ),
                              ),
                            ],
                          ),
                          /*SizedBox(height: 2.h),
                          Text(
                            widget.auction.description,
                            style: CustomTextStyle.kTextStyleF10.copyWith(
                              color: AppColors.grey.shade600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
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
                                GestureDetector(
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
                                      Text(
                                        _cachedCityName ??
                                            (_isGeocoding
                                                ? '...'
                                                : context.tr.address_location),
                                        style: CustomTextStyle.kTextStyleF9
                                            .copyWith(
                                              color: AppColors.grey.shade600,
                                              fontWeight: FontWeight.w500,
                                            ),
                                      ),
                                    ],
                                  ),
                                )
                              else
                                const SizedBox.shrink(),

                              const Spacer(),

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

                          SizedBox(height: 6.h),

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
                              SizedBox(width: 6.w),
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
                                  style: CustomTextStyle.kTextStyleF9.copyWith(
                                    color: AppColors.grey.shade600,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ),
                              SizedBox(width: 6.w),*/
                              Flexible(
                                child: Text(
                                  "${context.tr.minimum_increase}: ${widget.auction.minimumIncrease != null ? 'رس ${widget.auction.minimumIncrease}' : '—'}",
                                  style: CustomTextStyle.kTextStyleF9.copyWith(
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
                                style: CustomTextStyle.kTextStyleF9.copyWith(
                                  color: AppColors.grey,
                                ),
                              ),
                              SizedBox(width: 4.w),
                              Expanded(
                                child: Text(
                                  widget.auction.highestBidName,
                                  style: CustomTextStyle.kTextStyleF9.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primaryBlue,
                                  ),
                                  maxLines: 1,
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
                                style: CustomTextStyle.kTextStyleF9.copyWith(
                                  color: AppColors.error,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 6.h),
                          GestureDetector(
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
                        ],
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
