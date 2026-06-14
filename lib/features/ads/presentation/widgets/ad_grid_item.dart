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
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/ads/data/models/get_all_advertisement_response_model.dart';
import 'package:taskora/generated/assets.dart';
import 'package:taskora/generated/l10n.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/features/favorites/presentation/cubits/favorites_cubit.dart';
import 'package:taskora/features/favorites/presentation/cubits/favorites_state.dart';

class AdGridItem extends StatefulWidget {
  const AdGridItem({required this.advertisement, super.key});

  final Advertisement advertisement;

  @override
  State<AdGridItem> createState() => _AdGridItemState();
}

class _AdGridItemState extends State<AdGridItem> {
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
    final width = MediaQuery.sizeOf(context).width;
    final imageUrl = _getImageUrl();
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, state) {
        final isLiked = context.read<FavoritesCubit>().isAdFavorite(
          widget.advertisement.id,
        );
        return ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: width,
            maxHeight: 220.h,
          ),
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
              width: width * 0.65,
              height: 220.h,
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
                    height: 100.h,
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
                            child: imageUrl.isNotEmpty
                                ? CachedNetworkImage(
                                    imageUrl: imageUrl,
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
                                : ColoredBox(
                                    color: AppColors.grey.shade200,
                                    child: const Icon(Icons.image),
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
                              context.read<FavoritesCubit>().toggleAdFavorite(
                                widget.advertisement,
                              );
                            },
                            child: SvgPicture.asset(
                              isLiked
                                  ? Assets.svgsActiveHeart
                                  : Assets.svgsInactiveHeart,
                            ),
                          ),
                        ),
                        if (widget.advertisement.status != null)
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
                              ),
                              child: Text(
                                widget.advertisement.status! == "under_revision"
                                    ? S.of(context).under_revision
                                    : widget.advertisement.status! == "active"
                                    ? S.of(context).active
                                    : widget.advertisement.status!,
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
                              widget.advertisement.title ?? '',
                              style: CustomTextStyle.kTextStyleF11.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Flexible(
                            child: Text(
                              widget.advertisement.shortDescription ?? '',
                              style: CustomTextStyle.kTextStyleF8.copyWith(
                                fontWeight: Dimensions.w400Regular,
                                color: AppColors.grey,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            _formatPrice(widget.advertisement.price),
                            style: CustomTextStyle.kTextStyleF11.copyWith(
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            _formatDate(widget.advertisement.createdAt),
                            style: CustomTextStyle.kTextStyleF9.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(8.r),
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
