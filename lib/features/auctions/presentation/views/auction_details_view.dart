import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:taskora/core/constants/api_constants.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_state.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/core/shared/models/review_model.dart';
import 'package:taskora/core/shared/widgets/custom_form_field.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/ads/presentation/widgets/rating_summary_item.dart';
import 'package:taskora/features/ads/presentation/widgets/review_item.dart';
import 'package:taskora/features/auctions/data/models/auction_model.dart'
    as old_model;
import 'package:taskora/features/auctions/data/models/one_auction_details_response_model.dart';
import 'package:taskora/features/auctions/data/models/place_bid_response_model.dart';
import 'package:taskora/features/auctions/data/models/product_to_auction_mapper.dart';
import 'package:taskora/features/auctions/presentation/cubits/auction_details_cubit.dart';
import 'package:taskora/features/auctions/presentation/cubits/auction_details_state.dart';
import 'package:taskora/features/auctions/presentation/utils/bid_message_localizer.dart';
import 'package:taskora/features/auctions/presentation/widgets/auction_video_section.dart';
import 'package:taskora/features/auctions/presentation/widgets/auction_vehicle_details.dart';
import 'package:taskora/features/auctions/presentation/widgets/auctions_comments_section.dart';
import 'package:taskora/features/comments/presentation/cubits/comments_cubit.dart';
import 'package:taskora/features/comments/presentation/cubits/post_comment_cubit.dart';
import 'package:taskora/features/comments/presentation/cubits/post_review_cubit.dart';
import 'package:taskora/features/comments/presentation/cubits/post_review_state.dart';
import 'package:taskora/features/listings/presentation/widgets/contact_the_advertiser_section.dart';
import 'package:taskora/features/listings/presentation/widgets/listing_type_advantages_section.dart';
import 'package:taskora/features/listings/presentation/widgets/listing_type_details_image_section.dart';
import 'package:taskora/features/listings/presentation/widgets/listing_type_details_section.dart';
import 'package:taskora/features/listings/presentation/widgets/listing_type_number_section.dart';
import 'package:taskora/features/listings/presentation/widgets/location_and_public_facilities_section.dart';
import 'package:toastification/toastification.dart';

/// Parses a money value as sent by the API.
///
/// The API serialises money as a decimal string ("10000.00"). `int.tryParse`
/// rejects those outright and returns null, so parsing must go through
/// `double`. Getting this wrong silently produced 0, which made the
/// auto-increment dialog bid the bare `minimum_increase` instead of
/// `current price + minimum_increase` and the server answered 409.
double _parseAmount(String? value) => double.tryParse(value?.trim() ?? '') ?? 0;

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

  String _getHighestBidderName(BuildContext context, AuctionDetailsData data) {
    if (data.auctionBids.isEmpty) {
      return context.tr.auction_no_bids_yet;
    }

    try {
      // Try to find the highest bid from auction_bids
      // Since auction_bids is List<dynamic>, we need to handle it carefully
      double maxBid = double.negativeInfinity;
      String? highestBidderName;

      for (final bid in data.auctionBids) {
        if (bid is Map<String, dynamic>) {
          // Same key inconsistency as AuctionBid.bids_amount - the value may
          // arrive under `bid_amount`/`amount`, or as a number.
          final rawAmount =
              bid['bids_amount'] ?? bid['bid_amount'] ?? bid['amount'];
          final bidAmount = double.tryParse(rawAmount?.toString() ?? '0') ?? 0;
          if (bidAmount > maxBid) {
            maxBid = bidAmount;
            highestBidderName = null;
            final user = bid['user'];
            if (user is Map<String, dynamic>) {
              final firstName = user['first_name']?.toString() ?? '';
              final lastName = user['last_name']?.toString() ?? '';
              highestBidderName = "$firstName $lastName".trim();
              if (highestBidderName.isEmpty) {
                highestBidderName = user['name']?.toString().trim();
              }
            }
          }
        }
      }

      return highestBidderName != null && highestBidderName.isNotEmpty
          ? highestBidderName
          : context.tr.auction_bidder_unavailable;
    } catch (e) {
      return context.tr.auction_bidder_unavailable;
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
            child: Text(context.tr.auction_invalid_id),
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
              CustomSliverAppBar(),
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
                          padding: EdgeInsets.all(20),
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
                          context.tr.auction_details_error;
                      return SliverToBoxAdapter(
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.all(20),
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
                            padding: const EdgeInsets.all(20),
                            child: Text(
                              context.tr.auction_details_error,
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
                    final allImages = auctionDetails.images
                        .map((img) => _getImageUrl(img.path))
                        .toList();
                    final highestBidderName = _getHighestBidderName(
                      context,
                      auctionDetails,
                    );
                    // The details endpoint's raw `status` field is always
                    // "under_revision" regardless of the auction's real
                    // state, so derive it the same way the auctions list
                    // does: from the auction's end date/time.
                    final computedStatus = auctionDetails
                        .toProduct()
                        .toAuctionModel()
                        .status;
                    final currentPrice = _parseAmount(
                      auctionDetails.auction.currentPrice,
                    );
                    final minimumIncrease =
                        auctionDetails.auction.minimumIncrease;
                    // A non-null winner_id means the auction was bought via
                    // "buy now" or already awarded. It can happen well before
                    // end_date, so it must be checked independently of the
                    // countdown - otherwise the buy/bid actions stay live and
                    // the server rejects them with 409.
                    final isPurchased = auctionDetails.auction.winnerId != null;
                    final winnerName =
                        auctionDetails.auction.winner?.displayName ??
                        highestBidderName;

                    final currentUserId = context
                        .watch<UserCubit>()
                        .state
                        .maybeWhen(
                          loaded: (user) => user.id,
                          orElse: () => null,
                        );

                    return SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: Dimensions.p16.w,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            hGap20,
                            if (allImages.isNotEmpty)
                              ListingTypeDetailsImageSection(
                                listingType: ListingType.auction,
                                images: allImages,
                                auction: auctionDetails.toProduct(),
                              ),
                            AuctionVehicleDetails(details: auctionDetails),
                            hGap15,
                            ListingTypeNumberSection(
                              status: context.localizeAuctionStatus(
                                computedStatus,
                              ),
                              listingType: ListingType.auction,
                              sku: "#${auctionDetails.id}",
                            ),
                            hGap15,
                            ListingTypeDetailsSection(
                              listingType: ListingType.auction,
                              // Fall back to the listing price only when the
                              // auction has no live price yet.
                              price: currentPrice > 0
                                  ? currentPrice.round()
                                  : auctionDetails.price?.toInt(),
                            ),
                            hGap15,
                            if (auctionDetails.videoPath != null &&
                                auctionDetails.videoPath!.isNotEmpty)
                              AuctionVideoSection(
                                image: _getImageUrl(auctionDetails.videoPath),
                              ),
                            //if (auctionDetails.userId != currentUserId) ...[
                            hGap25,
                            ContactTheAdvertiserSection(
                              phoneNumber:
                                  auctionDetails.sellerPhone ??
                                  auctionDetails.user.phone,
                              sellerId: auctionDetails.userId,
                              productId: auctionDetails.id,
                              sellerName:
                                  '${auctionDetails.user.firstName} ${auctionDetails.user.lastName}'
                                      .trim(),
                            ),
                            //],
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
                              status: computedStatus,
                              highestBidderName: highestBidderName,
                              currentUserId: currentUserId,
                              isPurchased: isPurchased,
                              winnerName: winnerName,
                            ),
                            //if (auctionDetails.userId != currentUserId) ...[
                            // Once the auction is sold, bidding and
                            // auto-increment can only ever return 409.
                            if (!isPurchased) ...[
                              hGap15,
                              Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () => _showAutoIncrementDialog(
                                        context,
                                        auctionDetails,
                                      ),
                                      child: Text(
                                        context.tr.auto_increment,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 12.w),
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () {
                                        Navigator.pushNamed(
                                          context,
                                          Routes.auctionBids,
                                          arguments: auctionDetails.id,
                                        );
                                      },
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
                                  '${context.tr.bidding_is_at_a_value_of}: ${context.tr.riyal(minimumIncrease ?? 0)}',
                                  style: CustomTextStyle.kTextStyleF12,
                                ),
                              ),
                              hGap15,
                            ],
                            //],
                            // ElevatedButton(
                            //   style: ElevatedButton.styleFrom(
                            //     backgroundColor: AppColors.white,
                            //     foregroundColor: AppColors.primaryBlue,
                            //     elevation: 0,
                            //   ),
                            //   onPressed: () {},
                            //   child: Text(
                            //     context.tr.secure_payment,
                            //   ),
                            // ),
                            hGap15,
                            MultiBlocProvider(
                              providers: [
                                BlocProvider(
                                  create: (_) =>
                                      di<CommentsCubit>()
                                        ..loadComments(auctionDetails.id),
                                ),
                                BlocProvider(
                                  create: (_) => di<PostCommentCubit>(),
                                ),
                                BlocProvider(
                                  create: (_) => PostReviewCubit(),
                                ),
                              ],
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AuctionsCommentsSection(
                                    productId: auctionDetails.id,
                                  ),
                                  hGap25,
                                  _AuctionReviewsSection(
                                    reviews: auctionDetails.reviews,
                                    productId: auctionDetails.id,
                                  ),
                                ],
                              ),
                            ),
                            hGap20,
                            //const CarouselServiceWidget(),
                            hGap20,
                          ],
                        ),
                      ),
                    );
                  } catch (e) {
                    return SliverToBoxAdapter(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Text(
                            context.tr.auction_details_error,
                            style: CustomTextStyle.kTextStyleF14.copyWith(
                              color: AppColors.error,
                            ),
                          ),
                        ),
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAutoIncrementDialog(
    BuildContext context,
    AuctionDetailsData auctionDetails,
  ) {
    final cubit = context.read<AuctionDetailsCubit>();
    final currentPrice = _parseAmount(auctionDetails.auction.currentPrice);
    final minimumIncrease = auctionDetails.auction.minimumIncrease ?? 0;
    // Round up so a fractional current price can never land the bid below the
    // server's threshold (e.g. 10000.50 + 500 must be sent as 10501, not 10500).
    final requiredAmount = (currentPrice + minimumIncrease).ceil();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          title: Text(
            context.tr.auto_increment,
            style: CustomTextStyle.kTextStyleF18.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.primaryBlue,
            ),
          ),
          content: Text(
            context.tr.auction_confirm_bid(context.tr.riyal(requiredAmount)),
            style: CustomTextStyle.kTextStyleF14,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(
                context.tr.common_cancel,
                style: const TextStyle(color: AppColors.grey),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.of(dialogContext).pop();
                final response = await cubit.placeBid(
                  auctionDetails.id,
                  requiredAmount,
                );
                if (context.mounted) {
                  if (response.success) {
                    context.defaultSnackBar(
                      title: context.tr.success,
                      description: localizeBidMessage(
                        context,
                        response.message,
                        null,
                      ),
                      type: ToastificationType.success,
                    );
                  } else {
                    context.defaultSnackBar(
                      title: context.tr.error,
                      description: localizeBidMessage(
                        context,
                        response.message,
                        response.errors,
                      ),
                      type: ToastificationType.error,
                    );
                  }
                }
              },
              child: Text(context.tr.common_ok),
            ),
          ],
        );
      },
    );
  }
}

// Wrapper widget to handle auction status section with API data
class _AuctionStatusSectionWrapper extends StatefulWidget {
  const _AuctionStatusSectionWrapper({
    required this.auctionDetails,
    required this.status,
    required this.highestBidderName,
    required this.isPurchased,
    required this.winnerName,
    this.currentUserId,
  });

  final AuctionDetailsData auctionDetails;
  final String status;
  final String highestBidderName;
  final bool isPurchased;
  final String winnerName;
  final int? currentUserId;

  @override
  State<_AuctionStatusSectionWrapper> createState() =>
      _AuctionStatusSectionWrapperState();
}

class _AuctionStatusSectionWrapperState
    extends State<_AuctionStatusSectionWrapper> {
  late Duration _countdown;
  Timer? _timer;

  Duration _calculateCountdown() {
    try {
      final date = widget.auctionDetails.auction.endDate?.isNotEmpty == true
          ? widget.auctionDetails.auction.endDate!
          : widget.auctionDetails.auction.date;
      final endTime = widget.auctionDetails.auction.endTime;
      final startTime = widget.auctionDetails.auction.startTime;

      // Debug: Print the values we're working with
      debugPrint('Auction countdown calculation:');
      debugPrint('  date: $date');
      debugPrint('  endTime: $endTime');
      debugPrint('  startTime: $startTime');

      if (date.isEmpty) {
        debugPrint('  ERROR: date is empty');
        return Duration.zero;
      }

      final now = DateTime.now();
      DateTime? targetDateTime;

      // Try to parse as ISO format first (e.g., "2025-01-20T12:00:00" or "2025-01-20 12:00:00")
      DateTime? parsedDate;
      if (date.contains('T') || date.contains(' ')) {
        // Try ISO format or date-time format
        parsedDate = DateTime.tryParse(date);
        if (parsedDate != null) {
          debugPrint('  Parsed date as ISO/DateTime: $parsedDate');
        }
      }

      // If ISO parsing failed or date doesn't contain time, parse manually
      if (parsedDate == null) {
        // Parse date (format: YYYY-MM-DD)
        final dateParts = date.split('-');
        if (dateParts.length != 3) {
          debugPrint(
            '  ERROR: date format invalid, parts: ${dateParts.length}',
          );
          return Duration.zero;
        }

        final year = int.tryParse(dateParts[0]);
        final month = int.tryParse(dateParts[1]);
        final day = int.tryParse(dateParts[2]);

        if (year == null || month == null || day == null) {
          debugPrint(
            '  ERROR: date parsing failed - year: $year, month: $month, day: $day',
          );
          return Duration.zero;
        }

        // If end_time is available, use it
        if (endTime.isNotEmpty) {
          // Parse end time (format: HH:mm:ss or HH:mm)
          final timeParts = endTime.split(':');
          if (timeParts.length >= 2) {
            final hour = int.tryParse(timeParts[0]);
            final minute = int.tryParse(timeParts[1]);
            final second = timeParts.length > 2
                ? int.tryParse(timeParts[2]) ?? 0
                : 0;

            if (hour != null && minute != null) {
              targetDateTime = DateTime.utc(
                year,
                month,
                day,
                hour,
                minute,
                second,
              ).toLocal();
              debugPrint('  Calculated endDateTime: $targetDateTime');
            } else {
              debugPrint(
                '  ERROR: time parsing failed - hour: $hour, minute: $minute',
              );
            }
          }
        } else if (startTime.isNotEmpty) {
          // If no end_time, use start_time + some default duration (e.g., 24 hours)
          final timeParts = startTime.split(':');
          if (timeParts.length >= 2) {
            final hour = int.tryParse(timeParts[0]);
            final minute = int.tryParse(timeParts[1]);
            final second = timeParts.length > 2
                ? int.tryParse(timeParts[2]) ?? 0
                : 0;

            if (hour != null && minute != null) {
              final startDateTime = DateTime(
                year,
                month,
                day,
                hour,
                minute,
                second,
              );
              // Default to 24 hours after start if no end_time
              targetDateTime = startDateTime.add(const Duration(hours: 24));
              debugPrint(
                '  Calculated targetDateTime from startTime: $targetDateTime',
              );
            }
          }
        } else {
          debugPrint('  ERROR: Both endTime and startTime are empty');
        }
      } else {
        // Use parsed ISO date, but still need to apply end_time if available
        if (endTime.isNotEmpty) {
          final timeParts = endTime.split(':');
          if (timeParts.length >= 2) {
            final hour = int.tryParse(timeParts[0]);
            final minute = int.tryParse(timeParts[1]);
            final second = timeParts.length > 2
                ? int.tryParse(timeParts[2]) ?? 0
                : 0;

            if (hour != null && minute != null) {
              targetDateTime = DateTime.utc(
                parsedDate.year,
                parsedDate.month,
                parsedDate.day,
                hour,
                minute,
                second,
              ).toLocal();
              debugPrint(
                '  Calculated endDateTime from ISO date + endTime: $targetDateTime',
              );
            }
          }
        } else {
          // If date already includes time, use it directly
          targetDateTime = parsedDate.toLocal();
          debugPrint(
            '  Using parsed ISO date as targetDateTime: $targetDateTime',
          );
        }
      }

      if (targetDateTime == null) {
        debugPrint('  ERROR: targetDateTime is null');
        return Duration.zero;
      }

      final difference = targetDateTime.difference(now);
      debugPrint('  Now: $now');
      debugPrint('  Target: $targetDateTime');
      debugPrint(
        '  Difference: $difference (${difference.inDays}d ${difference.inHours.remainder(24)}h ${difference.inMinutes.remainder(60)}m ${difference.inSeconds.remainder(60)}s)',
      );

      return difference.isNegative ? Duration.zero : difference;
    } catch (e, stackTrace) {
      // Log error for debugging
      debugPrint('Error calculating countdown: $e');
      debugPrint('Stack trace: $stackTrace');
      return Duration.zero;
    }
  }

  @override
  void initState() {
    super.initState();
    _countdown = _calculateCountdown();
    // Update countdown every second
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _countdown = _calculateCountdown();
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // The details endpoint's raw status is unreliable (always
    // "under_revision"), so rely on the status computed from the auction's
    // end date/time instead - the same source used by the auctions list.
    final status = widget.status.toLowerCase();
    final isEnded =
        status == 'منتهى' || status == 'ended' || status == 'finished';

    // A sold auction is over regardless of how much time is left on the clock.
    if (isEnded || widget.isPurchased) {
      return _AuctionEndedSectionFromApi(
        auctionDetails: widget.auctionDetails,
        status: widget.status,
        highestBidderName: widget.winnerName,
        isPurchased: widget.isPurchased,
        currentUserId: widget.currentUserId,
      );
    } else {
      return _AuctionActiveSectionFromApi(
        auctionDetails: widget.auctionDetails,
        highestBidderName: widget.highestBidderName,
        countdown: _countdown,
        currentUserId: widget.currentUserId,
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
    this.currentUserId,
  });

  final AuctionDetailsData auctionDetails;
  final String highestBidderName;
  final Duration countdown;
  final int? currentUserId;

  String _formatCountdown(BuildContext context, Duration duration) {
    if (duration.isNegative || duration.inSeconds <= 0) {
      return "00:00:00";
    }
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    final days = duration.inDays;
    final hours = duration.inHours.remainder(24);
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    if (days > 0) {
      return '${context.tr.auction_countdown_days(days)} ${twoDigits(hours)}:${twoDigits(minutes)}:${twoDigits(seconds)}';
    }
    return "${twoDigits(hours)}:${twoDigits(minutes)}:${twoDigits(seconds)}";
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
                context.tr.riyal(
                  _parseAmount(auctionDetails.auction.currentPrice),
                ),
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
              flex: auctionDetails.userId == currentUserId ? 1 : 2,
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
                      context.tr.riyal(auctionDetails.price ?? 0),
                      style: CustomTextStyle.kTextStyleF12.copyWith(
                        color: AppColors.primaryBlue,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            //if (auctionDetails.userId != currentUserId) ...[
            wGap10,
            Expanded(
              child: ElevatedButton(
                onPressed: () async {
                  final cubit = context.read<AuctionDetailsCubit>();
                  final response = await cubit.buyNow(auctionDetails.id);
                  if (context.mounted) {
                    if (response.success) {
                      context.defaultSnackBar(
                        title: context.tr.success,
                        description: localizeBidMessage(
                          context,
                          response.message,
                          null,
                        ),
                        type: ToastificationType.success,
                      );
                    } else {
                      context.defaultSnackBar(
                        title: context.tr.error,
                        description: localizeBidMessage(
                          context,
                          response.message,
                          response.errors,
                        ),
                        type: ToastificationType.error,
                      );
                    }
                  }
                },
                child: Text(context.tr.buy_now),
              ),
            ),
            //],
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
                _formatCountdown(context, countdown),
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  color: AppColors.error,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        hGap20,
        // Sell Now: visible to the auction owner only.
        if (currentUserId != null &&
            auctionDetails.userId == currentUserId) ...[
          _SellNowButton(auctionId: auctionDetails.id),
          hGap20,
        ],
      ],
    );
  }
}

// Ended auction section using API data
class _AuctionEndedSectionFromApi extends StatelessWidget {
  const _AuctionEndedSectionFromApi({
    required this.auctionDetails,
    required this.status,
    required this.highestBidderName,
    required this.isPurchased,
    this.currentUserId,
  });

  final AuctionDetailsData auctionDetails;
  final String status;
  final String highestBidderName;
  final bool isPurchased;
  final int? currentUserId;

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
                isPurchased
                    ? "${context.tr.purchased_by}: \t$highestBidderName"
                    : highestBidderName,
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  color: AppColors.black,
                ),
              ),
              hGap10,
              Text(
                isPurchased
                    ? '${context.tr.final_price}: ${context.tr.riyal(_parseAmount(auctionDetails.auction.currentPrice))}'
                    : context.tr.riyal(
                        _parseAmount(auctionDetails.auction.currentPrice),
                      ),
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  color: AppColors.black,
                  fontWeight: FontWeight.w400,
                ),
              ),
              if (isPurchased) ...[
                hGap10,
                Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      size: 16.sp,
                      color: AppColors.success,
                    ),
                    SizedBox(width: 6.w),
                    Expanded(
                      child: Text(
                        context.tr.auction_already_purchased,
                        style: CustomTextStyle.kTextStyleF12.copyWith(
                          color: AppColors.success,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
        hGap15,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: auctionDetails.userId == currentUserId ? 1 : 1,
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
                      isPurchased
                          ? context.tr.auction_sold
                          : context.localizeAuctionStatus(status),
                      style: CustomTextStyle.kTextStyleF12.copyWith(
                        color: AppColors.black,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    hGap10,
                    Text(
                      context.tr.riyal(
                        _parseAmount(auctionDetails.auction.currentPrice),
                      ),
                      style: CustomTextStyle.kTextStyleF14.copyWith(
                        color: AppColors.primaryBlue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            //if (auctionDetails.userId != currentUserId) ...[
            // Buying an already-sold auction can only return 409.
            if (!isPurchased) ...[
              wGap15,
              Expanded(
                child: ElevatedButton(
                  onPressed: () async {
                    final cubit = context.read<AuctionDetailsCubit>();
                    final response = await cubit.buyNow(auctionDetails.id);
                    if (context.mounted) {
                      if (response.success) {
                        context.defaultSnackBar(
                          title: context.tr.success,
                          description: localizeBidMessage(
                            context,
                            response.message,
                            null,
                          ),
                          type: ToastificationType.success,
                        );
                      } else {
                        context.defaultSnackBar(
                          title: context.tr.error,
                          description: localizeBidMessage(
                            context,
                            response.message,
                            response.errors,
                          ),
                          type: ToastificationType.error,
                        );
                      }
                    }
                  },
                  child: Text(context.tr.buy_now),
                ),
              ),
            ],
            //],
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

// Reviews section for auctions
class _AuctionReviewsSection extends StatefulWidget {
  const _AuctionReviewsSection({
    required this.reviews,
    required this.productId,
  });

  final List<AuctionReviewModel> reviews;
  final int productId;

  @override
  State<_AuctionReviewsSection> createState() => _AuctionReviewsSectionState();
}

class _AuctionReviewsSectionState extends State<_AuctionReviewsSection> {
  late final TextEditingController _reviewController;
  String _currentReview = '';
  int _selectedRating = 0;

  @override
  void initState() {
    super.initState();
    _reviewController = TextEditingController();
  }

  @override
  void dispose() {
    _reviewController.dispose();
    super.dispose();
  }

  double _calculateAverageRating() {
    if (widget.reviews.isEmpty) {
      return 0.0;
    }
    final totalRating = widget.reviews
        .map((r) => r.rating)
        .fold(0, (sum, rating) => sum + rating);
    return totalRating / widget.reviews.length;
  }

  void _showAllReviewsDialog(BuildContext context) {
    // Get the cubit from the parent context before showing the dialog
    final cubit = context.read<AuctionDetailsCubit>();

    showDialog(
      context: context,
      builder: (dialogContext) => BlocProvider.value(
        value: cubit,
        child: BlocBuilder<AuctionDetailsCubit, AuctionDetailsState>(
          builder: (context, state) {
            // Get the latest reviews from the cubit state
            List<AuctionReviewModel> reviewsToShow = widget.reviews;

            // Try to get updated reviews from cubit state
            final stateType = state.runtimeType.toString();
            if (stateType.contains('Success')) {
              try {
                final auctionDetails =
                    (state as dynamic).auctionDetails as AuctionDetailsData;
                reviewsToShow = auctionDetails.reviews;
              } catch (e) {
                // Fallback to widget.reviews if extraction fails
              }
            }

            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Container(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.8,
                ),
                padding: EdgeInsets.all(16.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          context.tr.reviews,
                          style: CustomTextStyle.kTextStyleF18.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryBlue,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => Navigator.of(dialogContext).pop(),
                        ),
                      ],
                    ),
                    hGap15,
                    Expanded(
                      child: reviewsToShow.isEmpty
                          ? Center(
                              child: Text(
                                context.tr.No_results_found,
                                style: CustomTextStyle.kTextStyleF14,
                              ),
                            )
                          : ListView.builder(
                              shrinkWrap: true,
                              itemCount: reviewsToShow.length,
                              itemBuilder: (context, index) {
                                final review = reviewsToShow[index];
                                return Padding(
                                  padding: EdgeInsets.only(bottom: 15.h),
                                  child: ReviewItem(
                                    review: ReviewModel(
                                      name: review.user?.name ?? '—',
                                      imageUrl: '',
                                      reviewText: review.review,
                                      rating: review.rating,
                                      daysAgo: _formatDate(review.createdAt),
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  String _formatDate(String? value) {
    if (value == null || value.isEmpty) return '';
    final parsed = DateTime.tryParse(value);
    if (parsed == null) return value;
    return DateFormat('dd MMM yyyy, HH:mm').format(parsed.toLocal());
  }

  void _handleReviewSubmit(BuildContext context, int productId) {
    final text = _currentReview.trim();
    if (text.isEmpty || _selectedRating == 0) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PostReviewCubit>().submit(
        productId: productId,
        rating: _selectedRating,
        review: text,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PostReviewCubit, PostReviewState>(
      listener: (context, state) {
        if (state is PostReviewSuccess) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            _reviewController.clear();
            setState(() {
              _currentReview = '';
              _selectedRating = 0;
            });
            FocusScope.of(context).unfocus();

            // Refresh auction details to get updated reviews
            try {
              context.read<AuctionDetailsCubit>().refreshAuctionDetails(
                widget.productId,
              );
            } catch (e) {
              // AuctionDetailsCubit might not be available in this context
              // This is okay, the parent will handle the refresh
            }
          });

          context.defaultSnackBar(
            title: context.tr.common_success,
            description:
                state.response.message ??
                context.tr.operation_done_successfully,
            type: ToastificationType.success,
          );
          context.read<PostReviewCubit>().reset();
        } else if (state is PostReviewError) {
          context.scaffoldMessenger.showSnackBar(
            SnackBar(content: Text(state.message)),
          );
          context.defaultSnackBar(
            title: context.tr.common_error,
            description: state.message,
            type: ToastificationType.error,
          );
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Reviews section
          Text(
            context.tr.reviews,
            style: CustomTextStyle.kTextStyleF18.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.primaryBlue,
            ),
          ),
          hGap25,
          RatingSummaryItem(
            averageRating: _calculateAverageRating(),
            totalReviews: widget.reviews.length,
          ),
          hGap20,
          if (widget.reviews.isNotEmpty)
            Column(
              children: [
                ...widget.reviews
                    .take(3)
                    .map(
                      (review) => Padding(
                        padding: const EdgeInsets.only(bottom: 15),
                        child: ReviewItem(
                          review: ReviewModel(
                            name: review.user?.name ?? '—',
                            imageUrl: '',
                            reviewText: review.review,
                            rating: review.rating,
                            daysAgo: _formatDate(review.createdAt),
                          ),
                        ),
                      ),
                    ),
                if (widget.reviews.length > 3)
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: AppColors.white,
                      foregroundColor: AppColors.primaryBlue,
                      side: const BorderSide(color: AppColors.primaryBlue),
                    ),
                    onPressed: () => _showAllReviewsDialog(context),
                    child: Text(context.tr.show_all),
                  ),
              ],
            ),
          if (widget.reviews.isEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 15),
              child: Text(
                context.tr.No_results_found,
                style: CustomTextStyle.kTextStyleF14,
              ),
            ),
          hGap15,
          Align(
            alignment: Alignment.centerRight,
            heightFactor: 1,
            child: Wrap(
              spacing: 8.w,
              children: List.generate(
                5,
                (index) {
                  final starValue = index + 1;
                  final isFilled = starValue <= _selectedRating;
                  return IconButton(
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints.tight(Size(32.w, 32.w)),
                    onPressed: () {
                      setState(() {
                        _selectedRating = starValue;
                      });
                    },
                    icon: Icon(
                      Icons.star,
                      color: isFilled
                          ? AppColors.brightYellow
                          : AppColors.grey.shade400,
                      size: 28.sp,
                    ),
                  );
                },
              ),
            ),
          ),
          hGap25,
          CustomFormField(
            controller: _reviewController,
            hint: context.tr.review,
            stream: const Stream.empty(),
            //maxLines: 4,
            onChanged: (value) {
              setState(() {
                _currentReview = value;
              });
            },
            trailingButton: SizedBox(
              width: 60.w,
              height: 52.h,
              child: Center(
                child: BlocBuilder<PostReviewCubit, PostReviewState>(
                  builder: (context, state) {
                    final isLoading = state is PostReviewLoading;
                    final canSubmit =
                        _selectedRating > 0 &&
                        _currentReview.trim().isNotEmpty &&
                        !isLoading;

                    return IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      onPressed: canSubmit
                          ? () => _handleReviewSubmit(context, widget.productId)
                          : null,
                      icon: isLoading
                          ? SizedBox(
                              width: 14.w,
                              height: 14.w,
                              child: const CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.primaryBlue,
                              ),
                            )
                          : Transform.flip(
                              flipX:
                                  Directionality.of(context) ==
                                  ui.TextDirection.rtl,
                              child: Icon(
                                Icons.send,
                                color: canSubmit
                                    ? AppColors.primaryBlue
                                    : AppColors.grey.shade400,
                                size: 20.sp,
                              ),
                            ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// Sell Now: visible to the auction owner only.
// POST /api/v1/auctions/{id}/sell-now
// Closes the auction immediately and awards the product to the highest bidder.
// -----------------------------------------------------------------------------
class _SellNowButton extends StatefulWidget {
  const _SellNowButton({required this.auctionId});
  final int auctionId;

  @override
  State<_SellNowButton> createState() => _SellNowButtonState();
}

class _SellNowButtonState extends State<_SellNowButton> {
  bool _isLoading = false;

  Future<void> _confirmAndSell() async {
    if (_isLoading) return;
    final cubit = context.read<AuctionDetailsCubit>();
    final response = await showDialog<PlaceBidResponseModel>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => PopScope(
          canPop: !_isLoading,
          child: AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
            title: Row(
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  color: AppColors.accentOrange,
                  size: 24.sp,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    context.tr.auction_close_and_sell_title,
                    style: CustomTextStyle.kTextStyleF16.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.black,
                    ),
                  ),
                ),
              ],
            ),
            content: Text(
              context.tr.auction_close_and_sell_confirmation,
              style: CustomTextStyle.kTextStyleF13.copyWith(
                color: AppColors.grey.shade600,
                height: 1.5,
              ),
            ),
            actions: [
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.black,
                        side: BorderSide(color: AppColors.grey.shade400),
                        padding: EdgeInsets.symmetric(
                          vertical: 12.h,
                          horizontal: 8.w,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                      onPressed: _isLoading
                          ? null
                          : () => Navigator.of(dialogContext).pop(),
                      child: Text(
                        context.tr.common_cancel,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFFE53935),
                        side: const BorderSide(color: Color(0xFFE53935)),
                        padding: EdgeInsets.symmetric(
                          vertical: 12.h,
                          horizontal: 8.w,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                      onPressed: _isLoading
                          ? null
                          : () async {
                              setState(() => _isLoading = true);
                              setDialogState(() {});
                              final result = await cubit.sellNow(
                                widget.auctionId,
                                refreshDetails: false,
                              );
                              if (!dialogContext.mounted) return;
                              Navigator.of(dialogContext).pop(result);
                            },
                      child: _isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(
                              context.tr.auction_confirm_sell,
                              textAlign: TextAlign.center,
                            ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    if (!mounted) return;
    setState(() => _isLoading = false);
    if (response == null) return;

    if (response.success) {
      context.defaultSnackBar(
        title: context.tr.success,
        description: localizeBidMessage(context, response.message, null),
        type: ToastificationType.success,
      );
      cubit.refreshAuctionDetails(widget.auctionId);
    } else {
      context.defaultSnackBar(
        title: context.tr.error,
        description: localizeBidMessage(
          context,
          response.message,
          response.errors,
        ),
        type: ToastificationType.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _isLoading ? null : _confirmAndSell,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 14.h),
        decoration: BoxDecoration(
          gradient: _isLoading
              ? LinearGradient(
                  colors: [AppColors.grey.shade300, AppColors.grey.shade300],
                )
              : const LinearGradient(
                  colors: [Color(0xFFE53935), Color(0xFFB71C1C)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
          borderRadius: BorderRadius.circular(10.r),
          boxShadow: _isLoading
              ? []
              : [
                  BoxShadow(
                    color: const Color(0xFFE53935).withValues(alpha: 0.35),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: _isLoading
            ? Center(
                child: SizedBox(
                  width: 22.w,
                  height: 22.h,
                  child: const CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2.5,
                  ),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.gavel_rounded, color: Colors.white, size: 20.sp),
                  SizedBox(width: 8.w),
                  Text(
                    context.tr.auction_close_and_sell_now,
                    style: CustomTextStyle.kTextStyleF14.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// Sell Now button - auction owner only
