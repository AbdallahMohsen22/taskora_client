import 'package:flutter/material.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/features/ads/data/models/get_all_advertisement_response_model.dart';
import 'package:taskora/features/ads/presentation/widgets/ad_list_item.dart';

class AdsListView extends StatelessWidget {
  const AdsListView({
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

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final ad = filteredAds[index];
          return AdListItem(advertisement: ad);
        },
        childCount: filteredAds.length,
      ),
    );
  }
}
