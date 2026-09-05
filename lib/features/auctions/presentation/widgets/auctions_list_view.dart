import 'package:flutter/material.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/features/auctions/data/models/auction_model.dart';
import 'package:taskora/features/auctions/data/models/get_all_auctions_response_model.dart';
import 'package:taskora/features/auctions/data/models/product_to_auction_mapper.dart';
import 'package:taskora/features/auctions/presentation/widgets/auction_list_item.dart';

class AuctionsListView extends StatelessWidget {
  const AuctionsListView({
    required this.tab,
    required this.auctions,
    this.onAuctionUpdated,
    super.key,
  });

  final AuctionTabs tab;
  final List<Product> auctions;
  // Forwarded to each item so returning from the auction details screen
  // (e.g. after a buy-now/bid) can trigger the list to refetch.
  final VoidCallback? onAuctionUpdated;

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

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final auction = filteredAuctions[index];
          return AuctionListItem(
            auction: auction,
            onReturn: onAuctionUpdated,
          );
        },
        childCount: filteredAuctions.length,
      ),
    );
  }
}
