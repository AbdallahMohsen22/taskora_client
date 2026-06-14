import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/features/auctions/data/models/auction_model.dart';
import 'package:taskora/features/auctions/data/models/get_all_auctions_response_model.dart';
import 'package:taskora/features/auctions/data/models/product_to_auction_mapper.dart';
import 'package:taskora/features/auctions/presentation/widgets/auction_grid_item.dart';

class AuctionsGridView extends StatelessWidget {
  const AuctionsGridView({
    required this.tab,
    required this.auctions,
    super.key,
  });

  final AuctionTabs tab;
  final List<Product> auctions;

  List<AuctionModel> _filterAuctions() {
    final auctionModels = auctions
        .map((product) => product.toAuctionModel())
        .toList();

    if (tab == AuctionTabs.all) {
      return auctionModels;
    }

    return auctionModels.where((auction) => auction.type == tab).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filteredAuctions = _filterAuctions();

    if (filteredAuctions.isEmpty) {
      return const SliverToBoxAdapter(
        child: SizedBox.shrink(),
      );
    }

    return SliverGrid(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final auction = filteredAuctions[index];
          return AuctionGridItem(auction: auction);
        },
        childCount: filteredAuctions.length,
      ),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12.h,
        crossAxisSpacing: 12.w,
        childAspectRatio: 0.66,
      ),
    );
  }
}
