import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:taskora/core/constants/api_constants.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/main/offers/data/models/get_all_offers_response_model.dart';
import 'package:taskora/features/main/offers/presentation/cubits/offers_cubit.dart';

class OffersView extends StatelessWidget {
  const OffersView({super.key});

  bool _isOfferExpired(OfferItem offer) {
    if (offer.expireDate == null) return false;

    try {
      final expireDate = DateTime.parse(offer.expireDate!);
      final now = DateTime.now();
      return expireDate.isBefore(now);
    } catch (e) {
      return false;
    }
  }

  String _getOfferStatusText(OfferItem offer, BuildContext context) {
    if (_isOfferExpired(offer)) {
      return context.tr.unavailable;
    }
    return offer.status == 1 ? context.tr.available : context.tr.unavailable;
  }

  Color _getOfferStatusColor(OfferItem offer) {
    if (_isOfferExpired(offer)) {
      return AppColors.error;
    }
    return offer.status == 1 ? AppColors.success : AppColors.error;
  }

  String _formatExpireDate(String? expireDate) {
    if (expireDate == null) return '';

    try {
      final date = DateTime.parse(expireDate);
      return DateFormat('MMM dd, yyyy').format(date);
    } catch (e) {
      return expireDate;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          CustomSliverAppBar(
            //currentTab: Tabs.offers,
          ),
          SliverToBoxAdapter(child: SizedBox(height: Dimensions.p34.h)),
          BlocBuilder<OffersCubit, OffersState>(
            builder: (context, state) {
              return state.when(
                initial: () => const SliverToBoxAdapter(
                  child: SizedBox.shrink(),
                ),
                loading: () => const SliverToBoxAdapter(
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
                success: (offersData) {
                  if (offersData.isEmpty) {
                    return const SliverToBoxAdapter(
                      child: Center(
                        child: Text('No offers found'),
                      ),
                    );
                  }
                  return SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: Dimensions.p16.w),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final offer = offersData[index];
                          //final isAvailable = _isOfferAvailable(offer);
                          final statusText = _getOfferStatusText(
                            offer,
                            context,
                          );
                          final statusColor = _getOfferStatusColor(offer);

                          return Container(
                            margin: EdgeInsets.only(bottom: Dimensions.p16.h),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12.r),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.08),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Optional: Add expired overlay
                                // if (_isOfferExpired(offer))
                                //   Positioned(
                                //     top: 8,
                                //     right: 8,
                                //     child: Container(
                                //       padding: EdgeInsets.symmetric(
                                //         horizontal: 8.w,
                                //         vertical: 4.h,
                                //       ),
                                //       decoration: BoxDecoration(
                                //         color: AppColors.error.withOpacity(0.9),
                                //         borderRadius: BorderRadius.circular(4.r),
                                //       ),
                                //       child: Text(
                                //         context.tr.unavailable,
                                //         style: CustomTextStyle.kTextStyleF10.copyWith(
                                //           color: Colors.white,
                                //           fontWeight: FontWeight.bold,
                                //         ),
                                //       ),
                                //     ),
                                //   ),
                                ClipRRect(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(12.r),
                                    topRight: Radius.circular(12.r),
                                  ),
                                  child: Stack(
                                    children: [
                                      AspectRatio(
                                        aspectRatio: 343 / 105,
                                        child:
                                            offer.image != null &&
                                                offer.image!.isNotEmpty
                                            ? CachedNetworkImage(
                                                imageUrl:
                                                    "${ApiConstants.imageUrl}${offer.image}",
                                                fit: BoxFit.contain,
                                                placeholder: (context, url) =>
                                                    ColoredBox(
                                                      color: AppColors
                                                          .grey
                                                          .shade200,
                                                      child: const Center(
                                                        child:
                                                            CircularProgressIndicator(),
                                                      ),
                                                    ),
                                                errorWidget:
                                                    (context, url, error) =>
                                                        ColoredBox(
                                                          color: AppColors
                                                              .grey
                                                              .shade200,
                                                          child: const Icon(
                                                            Icons.error,
                                                          ),
                                                        ),
                                              )
                                            : ColoredBox(
                                                color: AppColors.grey.shade200,
                                                child: const Icon(Icons.image),
                                              ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(Dimensions.p16.r),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              offer.titleAr ?? "",
                                              style: CustomTextStyle
                                                  .kTextStyleF12
                                                  .copyWith(
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          Text(
                                            statusText,
                                            style: CustomTextStyle.kTextStyleF11
                                                .copyWith(
                                                  fontWeight: FontWeight.bold,
                                                  color: statusColor,
                                                ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 8.h),
                                      Text(
                                        Intl.getCurrentLocale() == "en"
                                            ? offer.descriptionEn ?? ""
                                            : offer.descriptionAr ?? "الوصف ",
                                        style: CustomTextStyle.kTextStyleF11
                                            .copyWith(
                                              fontWeight: FontWeight.w400,
                                            ),
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      // Show expire date if available
                                      if (offer.expireDate != null &&
                                          offer.expireDate!.isNotEmpty)
                                        Padding(
                                          padding: EdgeInsets.only(top: 8.h),
                                          child: Row(
                                            children: [
                                              Icon(
                                                Icons.calendar_today,
                                                size: 12.r,
                                                color: _isOfferExpired(offer)
                                                    ? AppColors.error
                                                    : AppColors.grey.shade600,
                                              ),
                                              SizedBox(width: 4.w),
                                              Text(
                                                '${context.tr.unavailable}: ${_formatExpireDate(offer.expireDate)}',
                                                style: CustomTextStyle
                                                    .kTextStyleF10
                                                    .copyWith(
                                                      color:
                                                          _isOfferExpired(offer)
                                                          ? AppColors.error
                                                          : AppColors
                                                                .grey
                                                                .shade600,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                        childCount: offersData.length,
                      ),
                    ),
                  );
                },
                empty: () => const SliverToBoxAdapter(
                  child: Center(
                    child: Text('No offers found'),
                  ),
                ),
                error: (message) => SliverToBoxAdapter(
                  child: Center(
                    child: Column(
                      children: [
                        Text(message),
                        ElevatedButton(
                          onPressed: () {
                            context.read<OffersCubit>().loadOffers();
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          // SliverToBoxAdapter(
          //   child: Padding(
          //     padding: EdgeInsets.symmetric(horizontal: Dimensions.p16.w),
          //     child: SizedBox(
          //       height: 200.h,
          //       child: const CarouselServiceWidget(),
          //     ),
          //   ),
          // ),
          SliverToBoxAdapter(child: SizedBox(height: Dimensions.p16.h)),
        ],
      ),
    );
  }
}
