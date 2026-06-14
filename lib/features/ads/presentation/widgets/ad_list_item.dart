import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:taskora/core/constants/api_constants.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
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
      return DateFormat('yyyy-MM-dd').format(date);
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
              height: 130.h,
              decoration: BoxDecoration(
                color: AppColors.primaryBlue.withValues(alpha: 0.05),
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
                    width: 130.w,
                    height: 130.h,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: ClipRRect(
                            borderRadius: BorderRadiusDirectional.only(
                              topStart: Radius.circular(12.r),
                              bottomStart: Radius.circular(12.r),
                            ),
                            child: imageUrl.isNotEmpty
                                ? CachedNetworkImage(
                                    imageUrl: imageUrl,
                                    fit: BoxFit.cover,
                                    fadeInDuration: Duration.zero,
                                    placeholder: (context, url) => Container(
                                      color: AppColors.grey.shade200,
                                      child: const Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                    ),
                                    errorWidget: (context, url, error) =>
                                        Container(
                                          color: AppColors.grey.shade200,
                                          child: const Icon(Icons.error),
                                        ),
                                  )
                                : Container(
                                    color: AppColors.grey.shade200,
                                    child: const Icon(Icons.image),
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
                                color: AppColors.primaryBlue,
                                borderRadius: BorderRadius.circular(8.r),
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
                                  widget.advertisement.title ?? '',
                                  style: CustomTextStyle.kTextStyleF12.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.black,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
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
                          SizedBox(height: 2.h),
                          Text(
                            widget.advertisement.shortDescription ?? '',
                            style: CustomTextStyle.kTextStyleF10.copyWith(
                              color: AppColors.grey.shade600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const Spacer(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _formatPrice(widget.advertisement.price),
                                style: CustomTextStyle.kTextStyleF12.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryBlue,
                                ),
                              ),
                              Text(
                                _formatDate(widget.advertisement.createdAt),
                                style: CustomTextStyle.kTextStyleF9.copyWith(
                                  color: AppColors.grey.shade500,
                                ),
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
