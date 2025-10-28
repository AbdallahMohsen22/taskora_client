import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:taskora/core/constants/api_constants.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/helpers/location_provider.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/booking/data/models/booking_data.dart';
import 'package:taskora/features/main/home/presentation/widgets/carousel_service_widget.dart';
import 'package:taskora/features/service_details/data/models/additional_services_response_model.dart';
import 'package:taskora/features/service_details/presentation/cubits/service_details_cubit.dart';
import 'package:taskora/features/service_details/presentation/cubits/service_details_state.dart';

class ServiceDetailsView extends StatefulWidget {
  const ServiceDetailsView({super.key});

  @override
  State<ServiceDetailsView> createState() => _ServiceDetailsViewState();
}

class _ServiceDetailsViewState extends State<ServiceDetailsView> {
  // Track selected additional services with quantities
  final Map<String, int> _selectedAdditionalServices = {};

  @override
  Widget build(BuildContext context) {
    final serviceId = ModalRoute.of(context)!.settings.arguments as int?;

    if (serviceId == null) {
      return Scaffold(
        body: Center(
          child: Text(
            'Service ID not provided',
            style: CustomTextStyle.kTextStyleF16.copyWith(
              color: AppColors.primaryBlue,
            ),
          ),
        ),
      );
    }

    return BlocProvider(
      create: (context) => di<ServiceDetailsCubit>()
        ..loadServiceDetails(
          serviceId,
          nearestBranchId: 1,
        ), // Default branch ID for now
      child: Scaffold(
        body: SafeArea(
          child: BlocBuilder<ServiceDetailsCubit, ServiceDetailsState>(
            builder: (context, state) {
              return CustomScrollView(
                slivers: [
                  CustomSliverAppBar(
                    locationFuture: LocationProvider.getLocation(),
                  ),
                  SliverToBoxAdapter(child: hGap20),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: Dimensions.p16.w,
                      ),
                      child: _buildContent(context, state),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, ServiceDetailsState state) {
    return state.when(
      initial: () => const SizedBox.shrink(),
      loading: () => const Center(
        child: CircularProgressIndicator(),
      ),
      success: (servicesDetailsData, additionalServices) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _getServiceName(context, servicesDetailsData.serviceDetails),
            style: CustomTextStyle.kTextStyleF16.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.primaryBlue,
            ),
          ),
          hGap20,
          if (servicesDetailsData.serviceDetails!.image != null &&
              servicesDetailsData.serviceDetails!.image!.isNotEmpty)
            Center(
              child: CachedNetworkImage(
                imageUrl:
                    "${ApiConstants.imageUrl}${servicesDetailsData.serviceDetails!.image!}",
                height: 180.h,
                width: double.infinity,
                fit: BoxFit.cover,
                errorWidget: (context, error, stackTrace) {
                  return Container(
                    height: 180.h,
                    width: double.infinity,
                    color: AppColors.grey.withValues(alpha: 0.1),
                    child: const Icon(Icons.image_not_supported),
                  );
                },
              ),
            ),
          hGap20,
          if (servicesDetailsData.serviceDetails!.descriptionAr != null &&
                  servicesDetailsData
                      .serviceDetails!
                      .descriptionAr!
                      .isNotEmpty ||
              servicesDetailsData.serviceDetails!.descriptionEn != null &&
                  servicesDetailsData
                      .serviceDetails!
                      .descriptionEn!
                      .isNotEmpty) ...[
            Text(
              context.tr.service_details,
              style: CustomTextStyle.kTextStyleF14.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.primaryBlue,
              ),
            ),
            hGap10,
            Text(
              _getServiceDescription(
                context,
                servicesDetailsData.serviceDetails,
              ),
              style: CustomTextStyle.kTextStyleF12.copyWith(
                fontWeight: FontWeight.w400,
                color: AppColors.primaryBlue,
              ),
            ),
            hGap20,
          ],
          Text(
            "${context.tr.price}: ${servicesDetailsData.serviceDetails?.price ?? '0'} ﷼",
            style: CustomTextStyle.kTextStyleF14.copyWith(
              color: AppColors.primaryBlue,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (servicesDetailsData.serviceDetails!.minutesCount != null) ...[
            hGap10,
            Text(
              "Duration: ${servicesDetailsData.serviceDetails!.minutesCount} minutes",
              style: CustomTextStyle.kTextStyleF12.copyWith(
                color: AppColors.primaryBlue,
              ),
            ),
          ],
          hGap20,
          ElevatedButton(
            onPressed: () {
              // Create BookingData with all required information
              final bookingData = BookingData.fromServiceDetails(
                serviceId: servicesDetailsData.serviceDetails!.id,
                nearestBranchId: servicesDetailsData.nearestBranchId,
                servicesDetailsData: servicesDetailsData,
                additionalServices: additionalServices,
                itemNumber: '1', // Default quantity
                type: 'pre-priced', // Default type
                selectedAdditionalServices:
                    _selectedAdditionalServices.isNotEmpty
                    ? _selectedAdditionalServices
                    : null,
              );

              // Navigate with comprehensive booking data
              context.pushNamed(
                Routes.firstStepBooking,
                arguments: bookingData,
              );
            },
            child: Text(context.tr.book),
          ),
          hGap35,

          // Additional Services Section
          if (additionalServices.isNotEmpty) ...[
            Text(
              'Additional Services',
              style: CustomTextStyle.kTextStyleF16.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.primaryBlue,
              ),
            ),
            hGap15,
            ...additionalServices.map(
              (service) => _buildAdditionalServiceCard(context, service),
            ),
            hGap35,
          ],

          const CarouselServiceWidget(),
        ],
      ),
      empty: () => Center(
        child: Text(
          'No service details found',
          style: CustomTextStyle.kTextStyleF16.copyWith(
            color: AppColors.primaryBlue,
          ),
        ),
      ),
      error: (message) => Center(
        child: Column(
          children: [
            Text(
              'Error loading service details',
              style: CustomTextStyle.kTextStyleF16.copyWith(
                color: AppColors.primaryBlue,
              ),
            ),
            hGap10,
            Text(
              message,
              style: CustomTextStyle.kTextStyleF12.copyWith(
                color: AppColors.grey,
              ),
            ),
            hGap20,
            ElevatedButton(
              onPressed: () {
                final serviceId =
                    ModalRoute.of(context)!.settings.arguments as int?;
                if (serviceId != null) {
                  context.read<ServiceDetailsCubit>().refreshServiceDetails(
                    serviceId,
                  );
                }
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  String _getServiceName(BuildContext context, serviceDetails) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return isArabic
        ? (serviceDetails.nameAr ?? serviceDetails.nameEn ?? '')
        : (serviceDetails.nameEn ?? serviceDetails.nameAr ?? '');
  }

  String _getServiceDescription(BuildContext context, serviceDetails) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return isArabic
        ? (serviceDetails.descriptionAr ?? serviceDetails.descriptionEn ?? '')
        : (serviceDetails.descriptionEn ?? serviceDetails.descriptionAr ?? '');
  }

  Widget _buildAdditionalServiceCard(
    BuildContext context,
    AdditionalService service,
  ) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final serviceName = isArabic ? service.nameAr : service.nameEn;
    final serviceDescription = isArabic
        ? service.descriptionAr
        : service.descriptionEn;

    return Container(
      margin: EdgeInsets.only(bottom: 15.r),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey.shade200,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  serviceName,
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryBlue,
                  ),
                ),
              ),
              if (service.isPopular == 1)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.r, vertical: 4.r),
                  decoration: BoxDecoration(
                    color: AppColors.successGreen.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    'Popular',
                    style: CustomTextStyle.kTextStyleF10.copyWith(
                      color: AppColors.successGreen,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          hGap10,
          if (serviceDescription.isNotEmpty) ...[
            Text(
              serviceDescription,
              style: CustomTextStyle.kTextStyleF12.copyWith(
                color: AppColors.grey.shade600,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            hGap10,
          ],
          Row(
            children: [
              Text(
                'Price: ${NumberFormat.currency(symbol: '﷼', decimalDigits: 2).format(service.price)}',
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryBlue,
                ),
              ),
              if (service.discount > 0) ...[
                wGap10,
                Text(
                  'After Discount: ${service.priceAfterDiscount} ﷼',
                  style: CustomTextStyle.kTextStyleF12.copyWith(
                    color: AppColors.successGreen,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
              if (_selectedAdditionalServices[service.id.toString()] !=
                  null) ...[
                wGap10,
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.r, vertical: 4.r),
                  decoration: BoxDecoration(
                    color: AppColors.successGreen,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    'Selected (${_selectedAdditionalServices[service.id.toString()]})',
                    style: CustomTextStyle.kTextStyleF10.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
          hGap15,
          Row(
            children: [
              // Quantity selector
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.grey.shade300),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              final currentQty =
                                  _selectedAdditionalServices[service.id
                                      .toString()] ??
                                  0;
                              if (currentQty > 0) {
                                _selectedAdditionalServices[service.id
                                        .toString()] =
                                    currentQty - 1;
                                if (_selectedAdditionalServices[service.id
                                        .toString()] ==
                                    0) {
                                  _selectedAdditionalServices.remove(
                                    service.id.toString(),
                                  );
                                }
                              }
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.all(8.r),
                            child: Icon(
                              Icons.remove_circle_outline,
                              size: 20,
                              color: AppColors.primaryBlue,
                            ),
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12.r),
                        child: Text(
                          '${_selectedAdditionalServices[service.id.toString()] ?? 0}',
                          style: CustomTextStyle.kTextStyleF12.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              final currentQty =
                                  _selectedAdditionalServices[service.id
                                      .toString()] ??
                                  0;
                              _selectedAdditionalServices[service.id
                                      .toString()] =
                                  currentQty + 1;
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.all(8.r),
                            child: Icon(
                              Icons.add_circle_outline,
                              size: 20,
                              color: AppColors.primaryBlue,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              // Add to booking button
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    // Add to main booking
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('$serviceName added to booking'),
                        backgroundColor: AppColors.successGreen,
                      ),
                    );

                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryBlue,
                    padding: EdgeInsets.symmetric(
                      vertical: 8.r,
                      horizontal: 16.r,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  child: Text(
                    'Add to Booking',
                    style: CustomTextStyle.kTextStyleF12.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
