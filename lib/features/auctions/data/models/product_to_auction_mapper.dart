import 'package:taskora/core/constants/api_constants.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/features/auctions/data/models/auction_model.dart';
import 'package:taskora/features/auctions/data/models/get_all_auctions_response_model.dart';

extension ProductToAuctionMapper on Product {
  AuctionModel toAuctionModel() {
    // Parse auction date and end time
    DateTime? auctionEndDateTime;
    var countdown = Duration.zero;
    var statusText = status ?? "غير محدد";

    try {
      // Parse end date (falling back to start date if null)
      final targetDateStr = auction.end_date ?? auction.date;
      if (targetDateStr != null) {
        final dateParts = targetDateStr.split('-');
        if (dateParts.length == 3) {
          final year = int.parse(dateParts[0]);
          final month = int.parse(dateParts[1]);
          final day = int.parse(dateParts[2]);

          // Parse end time (format: HH:mm:ss)
          if (auction.end_time != null) {
            final timeParts = auction.end_time!.split(':');
            if (timeParts.length >= 2) {
              final hour = int.parse(timeParts[0]);
              final minute = int.parse(timeParts[1]);

              // Parse as UTC first, then convert to local to avoid timezone mismatch
              auctionEndDateTime = DateTime.utc(year, month, day, hour, minute).toLocal();
              final now = DateTime.now();

              if (auctionEndDateTime.isAfter(now)) {
                countdown = auctionEndDateTime.difference(now);
                statusText = "جارى";
              } else {
                countdown = Duration.zero;
                statusText = "منتهى";
              }
            }
          }
        }
      }
    } on Object {
      // If parsing fails, use default values
      countdown = Duration.zero;
      statusText = status ?? "غير محدد";
    }

    // A non-null winner_id means the auction was bought via "buy now" or
    // otherwise awarded. That can happen well before end_date/end_time, so
    // it must override the date-derived status/countdown — otherwise list
    // and grid cards keep counting down and showing "جارى" for an auction
    // that is already sold.
    final isPurchased = auction.winner_id != null;
    if (isPurchased) {
      statusText = "منتهى";
      countdown = Duration.zero;
    }

    // Get highest bidder name
    var highestBidName = "لم يبدأ بعد";
    if (auction_bids != null && auction_bids!.isNotEmpty) {
      // Sort by bid amount (descending) and get the first one
      final sortedBids = List<AuctionBid>.from(auction_bids!)
        ..sort((a, b) {
          final aAmount = double.tryParse(a.bids_amount ?? '0') ?? 0;
          final bAmount = double.tryParse(b.bids_amount ?? '0') ?? 0;
          return bAmount.compareTo(aAmount);
        });
      if (sortedBids.isNotEmpty) {
        final highestBid = sortedBids.first;
        if (highestBid.user != null) {
          final firstName = highestBid.user!.first_name ?? '';
          final lastName = highestBid.user!.last_name ?? '';
          highestBidName = "$firstName $lastName".trim();
          if (highestBidName.isEmpty) {
            highestBidName = "لم يبدأ بعد";
          }
        }
      }
    }

    // Get image URL (use first image if available)
    final String imageUrl;
    if (images != null && images!.isNotEmpty) {
      final imagePath = images!.first.path;
      if (imagePath != null) {
        if (imagePath.startsWith('http')) {
          imageUrl = imagePath;
        } else {
          imageUrl = '${ApiConstants.imageUrl}$imagePath';
        }
      } else {
        imageUrl = "https://via.placeholder.com/150"; // fallback image
      }
    } else {
      imageUrl = "https://via.placeholder.com/150"; // fallback image
    }

    // Map type string to AuctionTabs enum
    var auctionType = AuctionTabs.all;
    if (type != null) {
      final typeLower = type!.toLowerCase();
      if (typeLower == 'previous' || typeLower == 'previousauctions') {
        auctionType = AuctionTabs.previousAuctions;
      } else if (typeLower == 'roaming' || typeLower == 'roamingauctions') {
        auctionType = AuctionTabs.roamingAuctions;
      }
    }

    // Format prices
    final currentPrice = auction.current_price ?? '0';
    final productPrice = price ?? 0;
    final priceAfterDiscount = "رس $currentPrice";
    final priceBeforeDiscount = "رس $productPrice";

    // Parse date for the model
    DateTime auctionDate;
    try {
      if (auction.date != null) {
        final dateParts = auction.date!.split('-');
        if (dateParts.length == 3) {
          final year = int.parse(dateParts[0]);
          final month = int.parse(dateParts[1]);
          final day = int.parse(dateParts[2]);

          if (auction.start_time != null && auction.start_time!.isNotEmpty) {
            final timeParts = auction.start_time!.split(':');
            if (timeParts.length >= 2) {
              final hour = int.parse(timeParts[0]);
              final minute = int.parse(timeParts[1]);
              final second = timeParts.length > 2 ? int.parse(timeParts[2]) : 0;
              auctionDate = DateTime.utc(year, month, day, hour, minute, second).toLocal();
            } else {
              auctionDate = DateTime(year, month, day);
            }
          } else {
            auctionDate = DateTime(year, month, day);
          }
        } else {
          auctionDate = DateTime.now();
        }
      } else {
        auctionDate = DateTime.now();
      }
    } on Object {
      auctionDate = DateTime.now();
    }

    return AuctionModel(
      id: (id ?? 0).toString(),
      title: title ?? '',
      description: (short_description?.isNotEmpty ?? false)
          ? short_description!
          : (description ?? ''),
      imageUrl: imageUrl,
      status: statusText,
      highestBidName: highestBidName,
      countdown: countdown,
      type: auctionType,
      priceAfterDiscount: priceAfterDiscount,
      priceBeforeDiscount: priceBeforeDiscount,
      minimumIncrease: auction.minimum_increase,
      date: auctionDate,
      bidsCount: auction_bids?.length ?? 0,
      endDateTime: auctionEndDateTime,
      startDateTime: auctionDate,
      originalProduct: this,
      isPurchased: isPurchased,
    );
  }
}
