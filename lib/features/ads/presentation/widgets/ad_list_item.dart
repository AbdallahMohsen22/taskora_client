import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:geocoding/geocoding.dart';
import 'package:intl/intl.dart';
import 'package:taskora/core/constants/api_constants.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/extensions/date_extensions.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/ads/data/models/get_all_advertisement_response_model.dart';
import 'package:taskora/generated/assets.dart';
import 'package:taskora/generated/l10n.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/features/favorites/presentation/cubits/favorites_cubit.dart';
import 'package:taskora/features/favorites/presentation/cubits/favorites_state.dart';

class AdListItem extends StatefulWidget {
  const AdListItem({required this.advertisement, super.key});

  final Advertisement advertisement;

  @override
  State<AdListItem> createState() => _AdListItemState();
}

class _AdListItemState extends State<AdListItem> {
  static final Map<String, String> _cityCache = {};

  String? _cachedCityName;
  bool _isGeocoding = false;

  @override
  void initState() {
    super.initState();
    _loadCityName();
  }

  Future<void> _loadCityName() async {
    final loc = widget.advertisement.location;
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

  void _viewLocationOnMap() {
    final loc = widget.advertisement.location;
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

  String _getImageUrl() {
    if (widget.advertisement.images != null &&
        widget.advertisement.images!.isNotEmpty) {
      final imagePath = widget.advertisement.images!.first.path ?? '';
      if (imagePath.startsWith('http')) {
        return imagePath;
      }
      return '${ApiConstants.imageUrl}$imagePath';
    }
    return '';
  }

  String _formatPrice(int? price) {
    if (price == null) return 'رس 0';
    return 'رس ${NumberFormat('#,###').format(price)}';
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

  @override
  Widget build(BuildContext context) {
    final imageUrl = _getImageUrl();
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, state) {
        final isLiked = context.read<FavoritesCubit>().isAdFavorite(
          widget.advertisement.id,
        );
        final isArabic = Localizations.localeOf(context).languageCode == 'ar';
        final category = widget.advertisement.category;
        final categoryName = category != null
            ? (isArabic
                  ? (category.nameAr ?? category.nameEn)
                  : (category.nameEn ?? category.nameAr))
            : null;
        return Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: GestureDetector(
            onTap: () {
              if (widget.advertisement.id != null) {
                context.pushNamed(
                  Routes.adDetails,
                  arguments: widget.advertisement.id,
                );
              }
            },
            child: Container(
              height: 150.h,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: AppColors.grey.withValues(alpha: 0.12),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.black.withValues(alpha: 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image & Status Section
                  SizedBox(
                    width: 130.w,
                    height: 150.h,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: ClipRRect(
                            borderRadius: BorderRadiusDirectional.only(
                              topStart: Radius.circular(16.r),
                              bottomStart: Radius.circular(16.r),
                            ),
                            child: imageUrl.isNotEmpty
                                ? CachedNetworkImage(
                                    imageUrl: imageUrl,
                                    fit: BoxFit.cover,
                                    fadeInDuration: Duration.zero,
                                    placeholder: (context, url) => Container(
                                      color: AppColors.grey.shade100,
                                      child: const Center(
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      ),
                                    ),
                                    errorWidget: (context, url, error) =>
                                        Container(
                                          color: AppColors.grey.shade100,
                                          child: Icon(
                                            Icons.image_not_supported_outlined,
                                            color: AppColors.grey.shade400,
                                          ),
                                        ),
                                  )
                                : Container(
                                    color: AppColors.grey.shade100,
                                    child: Icon(
                                      Icons.image_outlined,
                                      color: AppColors.grey.shade400,
                                    ),
                                  ),
                          ),
                        ),
                        if (widget.advertisement.status != null)
                          PositionedDirectional(
                            top: 8.h,
                            start: 8.w,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8.w,
                                vertical: 4.h,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primaryBlue.withValues(
                                  alpha: 0.9,
                                ),
                                borderRadius: BorderRadius.circular(6.r),
                              ),
                              child: Text(
                                widget.advertisement.status! == "under_revision"
                                    ? S.of(context).under_revision
                                    : widget.advertisement.status! == "active"
                                    ? S.of(context).active
                                    : widget.advertisement.status!,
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

                  // Info Column Section
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(12.r),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title + Favorite Icon
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  widget.advertisement.title ?? '',
                                  style: CustomTextStyle.kTextStyleF13.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.black,
                                    height: 1.25,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              SizedBox(width: 8.w),
                              GestureDetector(
                                onTap: () {
                                  context
                                      .read<FavoritesCubit>()
                                      .toggleAdFavorite(
                                        widget.advertisement,
                                      );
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

                          SizedBox(height: 6.h),

                          // Category Tag
                          /*if (categoryName != null && categoryName.isNotEmpty)
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 6.w,
                                vertical: 2.h,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primaryBlue.withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                              child: Text(
                                categoryName,
                                style: CustomTextStyle.kTextStyleF8.copyWith(
                                  color: AppColors.primaryBlue,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),*/
                          const Spacer(),

                          // Location + Date/Time Row
                          Row(
                            children: [
                              // Location
                              if (widget.advertisement.location != null &&
                                  widget.advertisement.location!.lat != null &&
                                  widget.advertisement.location!.long != null &&
                                  widget.advertisement.location!.lat!
                                      .trim()
                                      .isNotEmpty &&
                                  widget.advertisement.location!.long!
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
                                    _formatDate(widget.advertisement.createdAt),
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

                          // Price & Views Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Price
                              Text(
                                _formatPrice(widget.advertisement.price),
                                style: CustomTextStyle.kTextStyleF13.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryBlue,
                                ),
                              ),

                              // Views
                              if (widget.advertisement.viewsNumber != null)
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.remove_red_eye_outlined,
                                      size: 12.r,
                                      color: AppColors.grey.shade400,
                                    ),
                                    SizedBox(width: 4.w),
                                    Text(
                                      '${widget.advertisement.viewsNumber}',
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
                          GestureDetector(
                            onTap: () {
                              if (widget.advertisement.id != null) {
                                context.pushNamed(
                                  Routes.adDetails,
                                  arguments: widget.advertisement.id,
                                );
                              }
                            },
                            child: Container(
                              height: 26.h,
                              width: double.infinity,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColors.primaryBlue,
                                borderRadius: BorderRadius.circular(5.r),
                              ),
                              child: Text(
                                context.tr.viewAd,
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
