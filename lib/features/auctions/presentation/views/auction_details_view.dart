import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/constants/api_constants.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/helpers/location_provider.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/core/shared/widgets/custom_form_field.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/auctions/data/models/auction_model.dart'
    as old_model;
import 'package:taskora/features/auctions/data/models/one_auction_details_response_model.dart';
import 'package:taskora/features/auctions/presentation/cubits/auction_details_cubit.dart';
import 'package:taskora/features/auctions/presentation/cubits/auction_details_state.dart';
import 'package:taskora/features/auctions/presentation/widgets/auction_video_section.dart';
import 'package:taskora/features/auctions/presentation/widgets/auctions_comments_section.dart';
import 'package:taskora/features/listings/presentation/widgets/contact_the_advertiser_section.dart';
import 'package:taskora/features/listings/presentation/widgets/listing_type_advantages_section.dart';
import 'package:taskora/features/listings/presentation/widgets/listing_type_details_image_section.dart';
import 'package:taskora/features/listings/presentation/widgets/listing_type_details_images_list.dart';
import 'package:taskora/features/listings/presentation/widgets/listing_type_details_section.dart';
import 'package:taskora/features/listings/presentation/widgets/listing_type_number_section.dart';
import 'package:taskora/features/listings/presentation/widgets/location_and_public_facilities_section.dart';
import 'package:taskora/features/main/home/presentation/widgets/carousel_service_widget.dart';

class AuctionDetailsView extends StatefulWidget {
  const AuctionDetailsView({super.key});

  @override
  State<AuctionDetailsView> createState() => _AuctionDetailsViewState();
}

class _AuctionDetailsViewState extends State<AuctionDetailsView> {
  String _getImageUrl(String? path) {
    if (path == null || path.isEmpty) return '';
    if (path.startsWith('http')) {
      return path;
    }
    return '${ApiConstants.imageUrl}$path';
  }

  String _getHighestBidderName(AuctionDetailsData data) {
    if (data.auctionBids.isEmpty) {
      return "لم يبدأ بعد";
    }

    try {
      // Try to find the highest bid from auction_bids
      // Since auction_bids is List<dynamic>, we need to handle it carefully
      double maxBid = 0;
      String? highestBidderName;

      for (var bid in data.auctionBids) {
        if (bid is Map<String, dynamic>) {
          final bidAmount =
              double.tryParse(bid['bids_amount']?.toString() ?? '0') ?? 0;
          if (bidAmount > maxBid) {
            maxBid = bidAmount;
            final user = bid['user'];
            if (user is Map<String, dynamic>) {
              final firstName = user['first_name']?.toString() ?? '';
              final lastName = user['last_name']?.toString() ?? '';
              highestBidderName = "$firstName $lastName".trim();
            }
          }
        }
      }

      return highestBidderName ?? "لم يبدأ بعد";
    } catch (e) {
      return "لم يبدأ بعد";
    }
  }

  Duration _calculateCountdown(AuctionDetailsData data) {
    try {
      final endTimeStr = data.auction.endTime;
      if (endTimeStr.isEmpty) return Duration.zero;

      // Parse the end time (assuming format like "2025-01-20 12:00:00" or ISO format)
      final endTime = DateTime.tryParse(endTimeStr);
      if (endTime == null) return Duration.zero;

      final now = DateTime.now();
      final difference = endTime.difference(now);

      return difference.isNegative ? Duration.zero : difference;
    } catch (e) {
      return Duration.zero;
    }
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments;
    int? auctionId;

    // Handle different argument types
    if (args is int) {
      auctionId = args;
    } else if (args is String) {
      auctionId = int.tryParse(args);
    } else if (args is old_model.AuctionModel) {
      // Extract ID from AuctionModel and convert to int
      auctionId = int.tryParse(args.id);
    }

    if (auctionId == null) {
      return Scaffold(
        body: SafeArea(
          child: Center(
            child: Text('Invalid Auction ID'),
          ),
        ),
      );
    }

    return BlocProvider.value(
      value: di<AuctionDetailsCubit>()..loadAuctionDetails(auctionId),
      child: Scaffold(
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              CustomSliverAppBar(
                locationFuture: LocationProvider.getLocation(),
              ),
              BlocBuilder<AuctionDetailsCubit, AuctionDetailsState>(
                builder: (context, state) {
                  // Use pattern matching with runtime type checking
                  final stateType = state.runtimeType.toString();

                  if (stateType.contains('Initial') ||
                      stateType == 'AuctionDetailsState') {
                    return const SliverToBoxAdapter(
                      child: SizedBox.shrink(),
                    );
                  }

                  if (stateType.contains('Loading')) {
                    return const SliverToBoxAdapter(
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.all(20.0),
                          child: CircularProgressIndicator(),
                        ),
                      ),
                    );
                  }

                  if (stateType.contains('Error')) {
                    // Extract message from error state using dynamic access
                    try {
                      final message =
                          (state as dynamic).message as String? ??
                          'An error occurred';
                      return SliverToBoxAdapter(
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Text(
                              message,
                              style: CustomTextStyle.kTextStyleF14.copyWith(
                                color: AppColors.error,
                              ),
                            ),
                          ),
                        ),
                      );
                    } catch (e) {
                      return SliverToBoxAdapter(
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Text(
                              'An error occurred',
                              style: CustomTextStyle.kTextStyleF14.copyWith(
                                color: AppColors.error,
                              ),
                            ),
                          ),
                        ),
                      );
                    }
                  }

                  // Success state - extract auctionDetails
                  try {
                    final auctionDetails =
                        (state as dynamic).auctionDetails as AuctionDetailsData;
                    final firstImage = auctionDetails.images.isNotEmpty
                        ? _getImageUrl(auctionDetails.images.first.path)
                        : '';
                    final allImages = auctionDetails.images
                        .map((img) => _getImageUrl(img.path))
                        .toList();
                    final highestBidderName = _getHighestBidderName(
                      auctionDetails,
                    );
                    final countdown = _calculateCountdown(auctionDetails);
                    final currentPrice = auctionDetails.auction.currentPrice;
                    final minimumIncrease =
                        auctionDetails.auction.minimumIncrease;

                    return SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: Dimensions.p16.w,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            hGap20,
                            if (firstImage.isNotEmpty)
                              ListingTypeDetailsImageSection(
                                listingType: ListingType.auction,
                                image: firstImage,
                              ),
                            hGap25,
                            if (allImages.isNotEmpty)
                              ListingTypeDetailsImagesList(
                                listingType: ListingType.auction,
                                image: allImages.first,
                              ),
                            hGap15,
                            ListingTypeNumberSection(
                              status: auctionDetails.status,
                              listingType: ListingType.auction,
                              sku: "#${auctionDetails.id}",
                            ),
                            hGap15,
                            ListingTypeDetailsSection(
                              listingType: ListingType.auction,
                              price:
                                  int.tryParse(currentPrice) ??
                                  auctionDetails.price.toInt(),
                            ),
                            hGap15,
                            if (auctionDetails.videoPath != null &&
                                auctionDetails.videoPath!.isNotEmpty)
                              AuctionVideoSection(
                                image: _getImageUrl(auctionDetails.videoPath),
                              ),
                            hGap25,
                            const ContactTheAdvertiserSection(),
                            hGap25,
                            ListingTypeAdvantagesSection(
                              description: auctionDetails.description,
                              shortDescription: auctionDetails.shortDescription,
                            ),
                            hGap25,
                            LocationAndPublicFacilitiesSection(
                              auctionLocation: auctionDetails.location,
                            ),
                            hGap25,
                            _AuctionStatusSectionWrapper(
                              auctionDetails: auctionDetails,
                              highestBidderName: highestBidderName,
                              countdown: countdown,
                            ),
                            hGap15,
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () {},
                                    child: Text(
                                      context.tr.auto_increment,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 12.w),
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () {},
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.white,
                                      foregroundColor: AppColors.primaryBlue,
                                      shape: RoundedRectangleBorder(
                                        side: const BorderSide(
                                          color: AppColors.primaryBlue,
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          8.r,
                                        ),
                                      ),
                                      padding: EdgeInsets.symmetric(
                                        vertical: 12.h,
                                      ),
                                      elevation: 0,
                                    ),
                                    child: Text(
                                      context.tr.bidding,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            hGap15,
                            Center(
                              child: Text(
                                "${context.tr.bidding_is_at_a_value_of}: \t$minimumIncrease ر.س",
                                style: CustomTextStyle.kTextStyleF12,
                              ),
                            ),
                            hGap15,
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.white,
                                foregroundColor: AppColors.primaryBlue,
                                elevation: 0,
                              ),
                              onPressed: () {},
                              child: Text(
                                context.tr.secure_payment,
                              ),
                            ),
                            hGap15,
                            const AuctionsCommentsSection(),
                            hGap10,
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                backgroundColor: AppColors.white,
                                foregroundColor: AppColors.primaryBlue,
                                side: const BorderSide(
                                  color: AppColors.primaryBlue,
                                ),
                              ),
                              onPressed: () {},
                              child: Text(context.tr.show_all),
                            ),
                            hGap20,
                            CustomFormField(
                              hint: context.tr.comment,
                              stream: const Stream.empty(),
                              maxLines: 4,
                              onChanged: (value) {},
                              trailingButton: SizedBox(
                                width: 50.w,
                                height: 40.h,
                                child: Align(
                                  alignment: Alignment.centerRight,
                                  child: ElevatedButton(
                                    onPressed: () {},
                                    child: Text(
                                      context.tr.review,
                                      style: CustomTextStyle.kTextStyleF10
                                          .copyWith(
                                            color: AppColors.white,
                                          ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            hGap20,
                            const CarouselServiceWidget(),
                            hGap20,
                          ],
                        ),
                      ),
                    );
                  } catch (e) {
                    return SliverToBoxAdapter(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Text(
                            'Failed to load auction details',
                            style: CustomTextStyle.kTextStyleF14.copyWith(
                              color: AppColors.error,
                            ),
                          ),
                        ),
                      ),
                    );
                  }

                  // Default case - should not reach here
                  return const SliverToBoxAdapter(
                    child: SizedBox.shrink(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Wrapper widget to handle auction status section with API data
class _AuctionStatusSectionWrapper extends StatelessWidget {
  const _AuctionStatusSectionWrapper({
    required this.auctionDetails,
    required this.highestBidderName,
    required this.countdown,
  });

  final AuctionDetailsData auctionDetails;
  final String highestBidderName;
  final Duration countdown;

  @override
  Widget build(BuildContext context) {
    // Convert API data to the format expected by AuctionStatusSection
    // For now, we'll create a custom widget that works directly with API data
    final status = auctionDetails.status.toLowerCase();
    final isEnded =
        status == 'منتهى' || status == 'ended' || status == 'finished';

    if (isEnded) {
      return _AuctionEndedSectionFromApi(
        auctionDetails: auctionDetails,
        highestBidderName: highestBidderName,
      );
    } else {
      return _AuctionActiveSectionFromApi(
        auctionDetails: auctionDetails,
        highestBidderName: highestBidderName,
        countdown: countdown,
      );
    }
  }
}

// Active auction section using API data
class _AuctionActiveSectionFromApi extends StatelessWidget {
  const _AuctionActiveSectionFromApi({
    required this.auctionDetails,
    required this.highestBidderName,
    required this.countdown,
  });

  final AuctionDetailsData auctionDetails;
  final String highestBidderName;
  final Duration countdown;

  String _formatCountdown(Duration duration) {
    if (duration.isNegative || duration.inSeconds <= 0) {
      return "00:00:00";
    }
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);
    return "${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.grey.shade100,
            borderRadius: BorderRadius.circular(8.r),
          ),
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr.currently,
                style: CustomTextStyle.kTextStyleF16.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),
              hGap10,
              Text(
                "${auctionDetails.auction.currentPrice} ريال",
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  color: AppColors.black,
                ),
              ),
              hGap10,
              Text(
                "${context.tr.highest_bidder}: \t$highestBidderName",
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  color: AppColors.black,
                ),
              ),
            ],
          ),
        ),
        hGap15,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 2,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 20.w),
                decoration: BoxDecoration(
                  color: AppColors.grey.shade100,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.tr.lowest_bid_for_the_advertiser,
                      style: CustomTextStyle.kTextStyleF12.copyWith(
                        color: AppColors.black,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    hGap10,
                    Text(
                      "${auctionDetails.price} ريال",
                      style: CustomTextStyle.kTextStyleF12.copyWith(
                        color: AppColors.primaryBlue,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            wGap10,
            Expanded(
              child: ElevatedButton(
                onPressed: () {},
                child: Text(context.tr.buy_now),
              ),
            ),
          ],
        ),
        hGap15,
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: AppColors.grey.shade100,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr.countdown_timer,
                style: CustomTextStyle.kTextStyleF16.copyWith(
                  color: AppColors.black,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                "${_formatCountdown(countdown)} ساعة",
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  color: AppColors.error,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
        hGap20,
      ],
    );
  }
}

// Ended auction section using API data
class _AuctionEndedSectionFromApi extends StatelessWidget {
  const _AuctionEndedSectionFromApi({
    required this.auctionDetails,
    required this.highestBidderName,
  });

  final AuctionDetailsData auctionDetails;
  final String highestBidderName;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.grey.shade300),
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8.r),
          ),
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr.winner,
                style: CustomTextStyle.kTextStyleF16.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),
              hGap10,
              Text(
                highestBidderName,
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  color: AppColors.black,
                ),
              ),
              hGap10,
              Text(
                "${auctionDetails.auction.currentPrice} ريال",
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  color: AppColors.black,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
        hGap15,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 20.w),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  border: Border.all(color: AppColors.grey.shade300),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      auctionDetails.status,
                      style: CustomTextStyle.kTextStyleF12.copyWith(
                        color: AppColors.black,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    hGap10,
                    Text(
                      "${auctionDetails.auction.currentPrice} ريال",
                      style: CustomTextStyle.kTextStyleF14.copyWith(
                        color: AppColors.primaryBlue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            wGap15,
            Expanded(
              child: ElevatedButton(
                onPressed: () {},
                child: Text(context.tr.buy_now),
              ),
            ),
          ],
        ),
        hGap15,
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: AppColors.white,
            border: Border.all(color: AppColors.grey.shade300),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr.countdown_timer,
                style: CustomTextStyle.kTextStyleF16.copyWith(
                  color: AppColors.black,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                context.tr.finished,
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  color: AppColors.grey,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
        hGap20,
      ],
    );
  }
}
