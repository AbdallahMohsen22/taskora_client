import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/features/ads/data/models/base_ad_model.dart';
import 'package:taskora/generated/assets.dart';

class ListingTypeDetailsImageSection extends StatefulWidget {
  const ListingTypeDetailsImageSection({
    required this.listingType,
    required this.image,
    this.baseAd,
    super.key,
  });

  final BaseAd? baseAd;
  final ListingType listingType;
  final String image;

  @override
  State<ListingTypeDetailsImageSection> createState() =>
      _ListingTypeDetailsImageSectionState();
}

class _ListingTypeDetailsImageSectionState
    extends State<ListingTypeDetailsImageSection> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 300.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.r),
            // image: DecorationImage(
            //   fit: BoxFit.fill,
            //   image: AssetImage(
            //     widget.image,
            //   ),
            // ),
          ),
          child: CachedNetworkImage(
            imageUrl:
            widget.image,
            height: 300.h,
            width: double.infinity,
            fit: BoxFit.cover,
            errorWidget: (context, error, stackTrace) {
              return Container(
                height: 180.h,
                width: double.infinity,
                color: AppColors.grey.withValues(alpha: 0.1),
                child: const Icon(Icons.image_not_supported),
              );
            },
          ),
        ),

        IconButton(
          icon: SvgPicture.asset(
            isFavorite ? Assets.svgsActiveHeart : Assets.svgsInactiveHeart,
            height: 20.h,
            width: 20.w,
          ),
          onPressed: () {
            setState(() {
              isFavorite = !isFavorite;
            });
          },
        ),
      ],
    );
  }
}
