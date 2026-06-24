import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/features/ads/data/models/get_all_advertisement_response_model.dart';
import 'package:taskora/features/ads/presentation/widgets/ad_grid_item.dart';

class AdsGridView extends StatelessWidget {
  const AdsGridView({
    required this.tab,
    required this.advertisements,
    super.key,
  });

  final ListingTypeTabs tab;
  final List<Advertisement> advertisements;

  List<Advertisement> _filterAdvertisements() {
    if (tab == ListingTypeTabs.all) {
      return advertisements;
    }
    final typeString = tab == ListingTypeTabs.daily ? 'daily' : 'weekly';
    return advertisements
        .where((ad) => ad.type?.toLowerCase() == typeString)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final filteredAds = _filterAdvertisements();

    if (filteredAds.isEmpty) {
      return const SliverToBoxAdapter(
        child: SizedBox.shrink(),
      );
    }

    return SliverGrid(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final ad = filteredAds[index];
          return AdGridItem(advertisement: ad);
        },
        childCount: filteredAds.length,
      ),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12.h,
        crossAxisSpacing: 12.w,
        childAspectRatio: 0.68,
      ),
    );
  }
}
