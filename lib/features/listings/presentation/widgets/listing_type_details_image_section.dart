import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:taskora/core/shared/enums.dart';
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
          height: 200.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.r),
            image: DecorationImage(
              fit: BoxFit.fill,
              image: AssetImage(
                widget.image,
              ),
            ),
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
