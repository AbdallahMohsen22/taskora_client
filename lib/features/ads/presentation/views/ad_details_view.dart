import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/constants/api_constants.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/helpers/location_provider.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/ads/presentation/cubits/ad_details_cubit.dart';
import 'package:taskora/features/ads/presentation/cubits/ad_details_state.dart';
import 'package:taskora/features/ads/presentation/widgets/ad_details_ratings_section.dart';
import 'package:taskora/features/comments/presentation/cubits/comments_cubit.dart';
import 'package:taskora/features/comments/presentation/cubits/post_comment_cubit.dart';
import 'package:taskora/features/comments/presentation/cubits/post_review_cubit.dart';
import 'package:taskora/features/listings/presentation/widgets/contact_the_advertiser_section.dart';
import 'package:taskora/features/listings/presentation/widgets/listing_type_advantages_section.dart';
import 'package:taskora/features/listings/presentation/widgets/listing_type_details_image_section.dart';
import 'package:taskora/features/listings/presentation/widgets/listing_type_details_section.dart';
import 'package:taskora/features/listings/presentation/widgets/listing_type_number_section.dart';
import 'package:taskora/features/listings/presentation/widgets/location_and_public_facilities_section.dart';

class AdDetailsView extends StatefulWidget {
  const AdDetailsView({super.key});

  @override
  State<AdDetailsView> createState() => _AdDetailsViewState();
}

class _AdDetailsViewState extends State<AdDetailsView> {
  // @override
  // void initState() {
  //   super.initState();
  //   final args = ModalRoute.of(context)!.settings.arguments;
  //   // if (args is int) {
  //   //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //   //     context.read<AdDetailsCubit>().loadAdvertisementDetails(args);
  //   //   });
  //   // }
  // }

  String _getImageUrl(String? path) {
    if (path == null || path.isEmpty) return '';
    if (path.startsWith('http')) {
      return path;
    }
    return '${ApiConstants.imageUrl}$path';
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments;
    final advertisementId = args is int ? args : null;

    if (advertisementId == null) {
      return const Scaffold(
        body: SafeArea(
          child: Center(
            child: Text('Invalid Advertisement ID'),
          ),
        ),
      );
    }

    return BlocProvider.value(
      value: di<AdDetailsCubit>()..loadAdvertisementDetails(advertisementId),
      child: Scaffold(
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              CustomSliverAppBar(
                locationFuture: LocationProvider.getLocation(),
              ),
              BlocBuilder<AdDetailsCubit, AdDetailsState>(
                builder: (context, state) {
                  return SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Dimensions.p16,
                    ),
                    sliver: state.when(
                      initial: () => const SliverToBoxAdapter(
                        child: SizedBox.shrink(),
                      ),
                      loading: () => const SliverToBoxAdapter(
                        child: Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),
                      success: (advertisementDetails) {
                        final allImages = advertisementDetails.images != null
                            ? advertisementDetails.images!
                                  .map((img) => _getImageUrl(img.path))
                                  .toList()
                            : <String>[];

                        final currentUserId = context
                            .watch<UserCubit>()
                            .state
                            .maybeWhen(
                              loaded: (user) => user.id,
                              orElse: () => null,
                            );

                        return SliverList(
                          delegate: SliverChildListDelegate.fixed(
                            [
                              hGap25,
                              if (allImages.isNotEmpty)
                                ListingTypeDetailsImageSection(
                                  listingType: ListingType.advertisement,
                                  images: allImages,
                                  ad: advertisementDetails.toAdvertisement(),
                                ),
                              // hGap25,
                              // ListingTypeDetailsImagesList(
                              //   listingType: ListingType.advertisement,
                              //   image: firstImage,
                              // ),
                              hGap25,
                              ListingTypeNumberSection(
                                listingType: ListingType.advertisement,
                                status: advertisementDetails.status,
                                sku: advertisementDetails.SKU,
                              ),
                              hGap15,
                              ListingTypeDetailsSection(
                                listingType: ListingType.advertisement,
                                price: advertisementDetails.price,
                                adTitle: advertisementDetails.title,
                              ),
                              if (advertisementDetails.userId !=
                                  currentUserId) ...[
                                hGap25,
                                ContactTheAdvertiserSection(
                                  phoneNumber:
                                      advertisementDetails.sellerPhone ??
                                      advertisementDetails.user?.phone,
                                  sellerId: advertisementDetails.userId,
                                  productId: advertisementDetails.id,
                                  sellerName: advertisementDetails.user != null
                                      ? '${advertisementDetails.user!.firstName ?? ''} ${advertisementDetails.user!.lastName ?? ''}'
                                            .trim()
                                      : null,
                                ),
                              ],
                              hGap25,
                              ListingTypeAdvantagesSection(
                                description: advertisementDetails.description,
                                shortDescription:
                                    advertisementDetails.shortDescription,
                              ),
                              hGap25,
                              LocationAndPublicFacilitiesSection(
                                location: advertisementDetails.location,
                              ),
                              hGap25,
                              // ElevatedButton(
                              //   style: ElevatedButton.styleFrom(
                              //     elevation: 0,
                              //     backgroundColor: AppColors.white,
                              //     foregroundColor: AppColors.primaryBlue,
                              //     side: const BorderSide(
                              //       color: AppColors.primaryBlue,
                              //     ),
                              //   ),
                              //   onPressed: () {
                              //     //context.pushNamed(Routes.firstStepBooking);
                              //   },
                              //   child: Text(context.tr.secure_payment),
                              // ),
                              hGap25,
                              if (advertisementDetails.id != null)
                                MultiBlocProvider(
                                  providers: [
                                    BlocProvider(
                                      create: (_) =>
                                          di<CommentsCubit>()..loadComments(
                                            advertisementDetails.id!,
                                          ),
                                    ),
                                    BlocProvider(
                                      create: (_) => di<PostCommentCubit>(),
                                    ),
                                    BlocProvider(
                                      create: (_) => PostReviewCubit(),
                                    ),
                                  ],
                                  child: AdDetailsRatingsSection(
                                    productId: advertisementDetails.id!,
                                    reviews: advertisementDetails.reviews,
                                  ),
                                )
                              else
                                const SizedBox.shrink(),
                              hGap25,
                            ],
                          ),
                        );
                      },
                      error: (message) => SliverToBoxAdapter(
                        child: Center(
                          child: Column(
                            children: [
                              Text(message),
                              ElevatedButton(
                                onPressed: () {
                                  context
                                      .read<AdDetailsCubit>()
                                      .loadAdvertisementDetails(
                                        advertisementId,
                                      );
                                },
                                child: const Text('Retry'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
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
