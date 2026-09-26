import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/helpers/location_provider.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/utils/intent_utils.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/booking/presentation/widgets/accept_price_dialog.dart';
import 'package:taskora/features/booking/presentation/widgets/additional_info_widget.dart';
import 'package:taskora/features/booking/presentation/widgets/booking_step_header.dart';
import 'package:taskora/features/booking/presentation/widgets/help_us_improve_our_services_dialog.dart';
import 'package:taskora/features/booking/presentation/widgets/order_details_widget.dart';
import 'package:taskora/features/booking/presentation/widgets/price_accepted_details_section.dart';
import 'package:taskora/features/booking/presentation/widgets/reject_price_dialog.dart';
import 'package:taskora/features/booking/presentation/widgets/send_complaint_dialog.dart';
import 'package:taskora/features/booking/presentation/widgets/total_service_container.dart';
import 'package:taskora/features/booking/presentation/widgets/tracking_order_status_container.dart';
import 'package:taskora/features/main/orders/data/order_details_response_model.dart';
import 'package:taskora/features/main/orders/presentation/cubits/create_order_cubit.dart';
import 'package:taskora/features/main/orders/presentation/cubits/create_order_state.dart';
import 'package:taskora/features/main/orders/presentation/cubits/order_details_cubit.dart';
import 'package:taskora/generated/assets.dart';
import 'package:taskora/generated/l10n.dart';
import 'package:toastification/toastification.dart';

class ThirdStepBookingView extends StatefulWidget {
  const ThirdStepBookingView({super.key});

  @override
  State<ThirdStepBookingView> createState() => _ThirdStepBookingViewState();
}

class _ThirdStepBookingViewState extends State<ThirdStepBookingView> {
  int currentTrackingStep = 0;
  int? orderId;
  bool showTechnicianPopup = false;
  String? customerLocation;
  int?
  _lastLoadedOrderId; // Track the last orderId we loaded to prevent duplicate calls
  bool _isLoadingOrderDetails = false; // Flag to prevent concurrent loading

  @override
  void initState() {
    super.initState();

    // Get orderId from route arguments if available
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final routeArgs =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

      if (routeArgs != null && routeArgs.containsKey('orderId')) {
        final orderIdFromArgs = routeArgs['orderId'] as int?;
        logI(
          'ThirdStepBookingView: Received orderId from route args: $orderIdFromArgs',
        );
        if (orderIdFromArgs != null && orderId != orderIdFromArgs) {
          setState(() {
            orderId = orderIdFromArgs;
            // Reset last loaded order ID to allow loading new order
            _lastLoadedOrderId = null;
          });
          // Order details will be loaded automatically by the Builder widget
        }
      } else {
        // Fallback: Check the current state of CreateOrderCubit when view loads
        // This handles the case where order was created in previous screen
        final cubit = CreateOrderCubit.get(context);
        final currentState = cubit.state;
        logI('ThirdStepBookingView: Initial state - $currentState');

        currentState.maybeWhen(
          success: (paymentUrl, orderId, message) {
            logI(
              'ThirdStepBookingView: Found existing success state with orderId: $orderId',
            );
            if (orderId != null && this.orderId != orderId) {
              setState(() {
                this.orderId = orderId;
                // Reset last loaded order ID to allow loading new order
                _lastLoadedOrderId = null;
              });
              // Order details will be loaded automatically by the Builder widget
            }
          },
          orElse: () {},
        );
      }
    });

    // Load customer location
    _loadCustomerLocation();
  }

  Future<void> _loadCustomerLocation() async {
    try {
      final location = await LocationProvider.getLocation();
      if (mounted) {
        setState(() {
          customerLocation = location;
        });
      }
    } catch (e) {
      logE('Error loading customer location: $e');
    }
  }

  /// pending, accepted, cancelled, completed, technician_inspected, price_set,
  /// postponed
  /// Maps order status to tracking step
  /// Step 0: pending - Order confirmed, searching for technician
  /// Step 1: accepted - Best technician found
  /// Step 2: technician_inspected, price_set - Technician on way for inspection , waiting for price from Technician to set because the service is not priced
  /// Step 3: completed - Service completed
  /// -1: cancelled - Order cancelled
  /// -2: postponed - Order postponed to a new date
  int _getTrackingStepFromStatus(String? status) {
    if (status == null) return 0;

    switch (status.toLowerCase()) {
      case 'pending':
        return 0;
      case 'accepted':
        return 1;
      case 'technician_inspected':
      case 'price_set':
        return 2;
      case 'completed':
        return 3;
      case 'cancelled':
        return -1; // Special case for cancelled
      case 'postponed':
        return -2; // Special case for postponed — was silently falling
      // through to "pending" (step 0) before, showing a misleading
      // "searching for technician" message for a postponed order.
      default:
        return 0;
    }
  }

  Future<void> _loadOrderDetails(BuildContext context, int orderId) async {
    // Prevent duplicate calls for the same orderId
    if (_lastLoadedOrderId == orderId) {
      logI(
        'Order details already loaded for orderId: $orderId, skipping duplicate call',
      );
      return;
    }

    // Prevent concurrent loading
    if (_isLoadingOrderDetails) {
      logI('Order details already being loaded, skipping duplicate call');
      return;
    }

    // Use Builder to get context with access to BlocProvider
    try {
      _isLoadingOrderDetails = true;
      final cubit = OrderDetailsCubit.get(context);
      // Check if we already have the data
      final currentState = cubit.state;
      if (currentState.isSuccess && currentState.orderDetails?.id == orderId) {
        logI(
          'Order details already available for orderId: $orderId, skipping API call',
        );
        _lastLoadedOrderId = orderId;
        _isLoadingOrderDetails = false;
        return;
      }

      await cubit.getOrderDetails(orderId);
      _lastLoadedOrderId = orderId;
      logI('Successfully loaded order details for orderId: $orderId');
    } catch (e) {
      logE('Error accessing OrderDetailsCubit: $e');
      // Reset so we can retry if needed
      _lastLoadedOrderId = null;
    } finally {
      _isLoadingOrderDetails = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CreateOrderCubit, CreateOrderState>(
      listener: (context, state) {
        state.when(
          initial: () {},
          loading: () {},
          success: (paymentUrl, orderId, message) {
            // Order created successfully
            logI(
              'ThirdStepBookingView: Order success - paymentUrl: $paymentUrl, orderId: $orderId, message: $message',
            );
            // Store the order ID for review functionality
            if (orderId != null && this.orderId != orderId) {
              setState(() {
                this.orderId = orderId;
                // Reset last loaded order ID to allow loading new order
                _lastLoadedOrderId = null;
              });
              // Order details will be loaded automatically by the Builder widget
            }
            if (paymentUrl != null) {
              logI(
                'ThirdStepBookingView: Navigating to PaymentWebView with URL: $paymentUrl',
              );
              // Navigate to payment web view
              context.pushNamed(
                Routes.paymentWebView,
                arguments: {
                  'paymentUrl': paymentUrl,
                  'onPaymentSuccess': () {
                    logI(
                      'ThirdStepBookingView: Payment success callback triggered, navigating with orderId: $orderId',
                    );
                    // Navigate to tracking order view after successful payment
                    Navigator.of(context).pushNamedAndRemoveUntil(
                      Routes.thirdStepBooking,
                      arguments: {'orderId': orderId},
                      (route) => false, // Remove all previous routes
                    );
                  },
                },
              );
            } else {
              logI(
                'ThirdStepBookingView: No payment URL, showing success message',
              );
              // Show success message if no payment URL

              context.defaultSnackBar(
                title: S.of(context).common_success,
                description: message,
                type: ToastificationType.success,
              );
            }
          },
          error: (message) {
            context.defaultSnackBar(
              title: S.of(context).common_error,
              description: message,
              type: ToastificationType.error,
            );
          },
        );
      },
      child: BlocProvider(
        create: (context) => di<OrderDetailsCubit>(),
        child: Builder(
          builder: (builderContext) {
            // Load order details when BlocProvider is available
            // Only load if we have an orderId and haven't loaded it yet
            if (orderId != null && _lastLoadedOrderId != orderId) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted &&
                    orderId != null &&
                    _lastLoadedOrderId != orderId) {
                  _loadOrderDetails(builderContext, orderId!);
                }
              });
            }

            return BlocListener<OrderDetailsCubit, OrderDetailsState>(
              listener: (context, state) {
                if (state.isSuccess && state.orderDetails != null) {
                  // Update tracking step based on order status
                  final orderStatus = state.orderDetails!.status;
                  final trackingStep = _getTrackingStepFromStatus(orderStatus);

                  if (mounted) {
                    setState(() {
                      currentTrackingStep = trackingStep;
                      // Show technician popup when order is completed (step 3)
                      if (trackingStep == 3) {
                        showTechnicianPopup = true;
                      }
                    });
                  }
                }
              },
              child: Scaffold(
                body: SafeArea(
                  child: Stack(
                    children: [
                      CustomScrollView(
                        slivers: [
                          CustomSliverAppBar(),
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: Dimensions.p16.w,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  BookingStepHeader(
                                    currentStepTitle: context.tr.third_step,
                                    title: context.tr.track_order,
                                    currentStep: 2,
                                  ),
                                  hGap30,

                                  BlocBuilder<
                                    OrderDetailsCubit,
                                    OrderDetailsState
                                  >(
                                    builder: (context, state) {
                                      final orderData = state.isSuccess
                                          ? state.orderDetails
                                          : null;
                                      final isArabic =
                                          Localizations.localeOf(
                                            context,
                                          ).languageCode ==
                                          'ar';
                                      final statusLabel = isArabic
                                          ? orderData?.statusLabelAr
                                          : orderData?.statusLabelEn;

                                      return TrackingOrderStatusContainer(
                                        currentTrackingStep:
                                            currentTrackingStep,
                                        statusLabel: statusLabel,
                                        cancellationReason:
                                            orderData?.cancellationReason,
                                        postponedDate: orderData?.postponedDate,
                                        postponeReason:
                                            orderData?.postponeReason,
                                      );
                                    },
                                  ),
                                  hGap20,

                                  if (currentTrackingStep == 0)
                                    const AdditionalInfoWidget()
                                  else
                                    const SizedBox(),
                                  hGap20,

                                  BlocBuilder<
                                    OrderDetailsCubit,
                                    OrderDetailsState
                                  >(
                                    builder: (context, state) {
                                      if (state.isSuccess &&
                                          state.orderDetails != null) {
                                        final orderData = state.orderDetails!;

                                        return Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            OrderDetailsWidget(
                                              location: customerLocation,
                                              orderData: orderData,
                                            ),
                                            hGap20,

                                            // Display service name
                                            if (orderData.service != null)
                                              Container(
                                                width: double.infinity,
                                                padding: EdgeInsets.all(16.r),
                                                decoration: BoxDecoration(
                                                  color: AppColors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        14.r,
                                                      ),
                                                  border: Border.all(
                                                    color:
                                                        AppColors.grey.shade100,
                                                  ),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: AppColors.grey
                                                          .withValues(
                                                            alpha: 0.06,
                                                          ),
                                                      blurRadius: 10,
                                                      offset: const Offset(
                                                        0,
                                                        3,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                child: Row(
                                                  children: [
                                                    Container(
                                                      width: 36.w,
                                                      height: 36.w,
                                                      decoration: BoxDecoration(
                                                        color: AppColors
                                                            .primary
                                                            .shade500
                                                            .withValues(
                                                              alpha: 0.1,
                                                            ),
                                                        shape: BoxShape.circle,
                                                      ),
                                                      child: Center(
                                                        child:
                                                            SvgPicture.asset(
                                                              Assets
                                                                  .svgsService,
                                                              width: 18.w,
                                                              colorFilter:
                                                                  ColorFilter.mode(
                                                                    AppColors
                                                                        .primary
                                                                        .shade500,
                                                                    BlendMode
                                                                        .srcIn,
                                                                  ),
                                                            ),
                                                      ),
                                                    ),
                                                    SizedBox(width: 12.w),
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            context.tr.service,
                                                            style: CustomTextStyle
                                                                .kTextStyleF11
                                                                .copyWith(
                                                                  color: AppColors
                                                                      .grey
                                                                      .shade400,
                                                                ),
                                                          ),
                                                          SizedBox(
                                                            height: 3.h,
                                                          ),
                                                          Text(
                                                            _getLocalizedServiceName(
                                                              context,
                                                              orderData
                                                                  .service!,
                                                            ),
                                                            style: CustomTextStyle
                                                                .kTextStyleF14
                                                                .copyWith(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w700,
                                                                ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),

                                            /// Display technician details if status is accepted
                                            if (orderData.status
                                                        ?.toLowerCase() ==
                                                    'accepted' &&
                                                orderData.technician != null)
                                              ..._buildTechnicianDetails(
                                                context,
                                                orderData.technician!,
                                              ),

                                            // Display additional services
                                            if (orderData.additionalServices !=
                                                    null &&
                                                orderData
                                                    .additionalServices!
                                                    .isNotEmpty)
                                              ..._buildAdditionalServices(
                                                context,
                                                orderData.additionalServices!,
                                              ),
                                          ],
                                        );
                                      }

                                      return OrderDetailsWidget(
                                        location: customerLocation,
                                      );
                                    },
                                  ),

                                  hGap20,

                                  /// Display TotalServiceContainer if type is priced_service
                                  BlocBuilder<
                                    OrderDetailsCubit,
                                    OrderDetailsState
                                  >(
                                    builder: (context, state) {
                                      if (state.isSuccess &&
                                          state.orderDetails != null) {
                                        final orderData = state.orderDetails!;

                                        // Check if type is priced_service
                                        if (orderData.type?.toLowerCase() ==
                                            'priced_service') {
                                          final details = orderData.details;

                                          if (details != null) {
                                            return TotalServiceContainer(
                                              paymentMethod:
                                                  details.paymentMethod,
                                              subtotal: details.subTotalPrice,
                                              serviceFee: details.addedValue
                                                  ?.toStringAsFixed(2),
                                              total: details.totalPrice,
                                              discountValue: details
                                                  .discountValue
                                                  ?.toStringAsFixed(2),
                                              addedValue: details.addedValue
                                                  ?.toStringAsFixed(2),
                                              pricePerService:
                                                  details.pricePerService,
                                              acceptPrice: details.acceptPrice,
                                            );
                                          }
                                        }
                                      }
                                      return const SizedBox.shrink();
                                    },
                                  ),
                                  hGap35,

                                  /// Accept/Reject price — shown while the
                                  /// technician has set a price the customer
                                  /// hasn't decided on yet (backend gates
                                  /// this with can_accept_price/
                                  /// can_reject_price rather than us
                                  /// re-deriving it from type/status).
                                  BlocBuilder<
                                    OrderDetailsCubit,
                                    OrderDetailsState
                                  >(
                                    builder: (context, state) {
                                      if (state.isSuccess &&
                                          state.orderDetails != null) {
                                        final orderData = state.orderDetails!;
                                        if (orderData.canAcceptPrice == true ||
                                            orderData.canRejectPrice == true) {
                                          return _buildPriceDecisionSection(
                                            context,
                                            orderData,
                                          );
                                        }
                                        // Once the customer has decided,
                                        // can_accept_price/can_reject_price
                                        // both go false and the decision
                                        // banner above disappears — show the
                                        // finalized breakdown in its place.
                                        if (orderData.type?.toLowerCase() ==
                                                'technician_priced' &&
                                            orderData.isPriceAccepted == true) {
                                          return Padding(
                                            padding: EdgeInsets.only(
                                              bottom: 20.h,
                                            ),
                                            child: PriceAcceptedDetailsSection(
                                              orderData: orderData,
                                            ),
                                          );
                                        }
                                      }
                                      return const SizedBox.shrink();
                                    },
                                  ),

                                  /// Review Order button
                                  if (currentTrackingStep == 3)
                                    Center(
                                      child: Wrap(
                                        alignment: WrapAlignment.center,
                                        runSpacing: 20,
                                        crossAxisAlignment:
                                            WrapCrossAlignment.center,
                                        children: [
                                          //Review Order button
                                          TextButton(
                                            style: const ButtonStyle(
                                              foregroundColor:
                                                  WidgetStatePropertyAll(
                                                    AppColors.success,
                                                  ),
                                            ),
                                            onPressed: () {
                                              if (orderId != null) {
                                                showDialog(
                                                  barrierDismissible: false,
                                                  context: context,
                                                  builder: (context) =>
                                                      HelpUsImproveOurServicesDialog(
                                                        orderId: orderId!,
                                                      ),
                                                );
                                              } else {
                                                context.defaultSnackBar(
                                                  title: S
                                                      .of(context)
                                                      .common_error,
                                                  description: context
                                                      .tr
                                                      .orderIdNotAvailableForReview,
                                                  type:
                                                      ToastificationType.error,
                                                );
                                              }
                                            },
                                            child: Text(
                                              context.tr.service_review,
                                            ),
                                          ),

                                          // Send Complaint button
                                          TextButton(
                                            style: const ButtonStyle(
                                              foregroundColor:
                                                  WidgetStatePropertyAll(
                                                    AppColors.error,
                                                  ),
                                            ),
                                            onPressed: () {
                                              if (orderId != null) {
                                                showDialog(
                                                  barrierDismissible: false,
                                                  context: context,
                                                  builder: (context) =>
                                                      SendComplaintDialog(
                                                        orderId: orderId!,
                                                      ),
                                                );
                                              } else {
                                                context.defaultSnackBar(
                                                  title: S
                                                      .of(context)
                                                      .common_error,
                                                  description: context
                                                      .tr
                                                      .orderIdNotAvailableForComplaint,
                                                  type:
                                                      ToastificationType.error,
                                                );
                                              }
                                            },
                                            child: Text(
                                              context.tr.sendComplaint,
                                            ),
                                          ),

                                          // Back to home button
                                          TextButton(
                                            style: const ButtonStyle(
                                              foregroundColor:
                                                  WidgetStatePropertyAll(
                                                    AppColors.darkGrey,
                                                  ),
                                            ),
                                            onPressed: () {
                                              context.pushNamedAndRemoveUntil(
                                                Routes.navBar,
                                                predicate: (route) => false,
                                              );
                                            },
                                            child: Text(
                                              context.tr.back_to_home,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  hGap20,

                                  /// cancel order button
                                  /*if (currentTrackingStep != 3 &&
                                      currentTrackingStep != -1)
                                    Center(
                                      child: TextButton(
                                        onPressed: () {},
                                        child: Text(context.tr.cancel_order),
                                      ),
                                    ),*/

                                  /// back to home button
                                  // TrackingOrderStatusContainer now renders
                                  // its own cancelled/postponed banner above,
                                  // so this just needs to cover every state
                                  // that isn't the completed step's own row.
                                  if (currentTrackingStep != 3)
                                    Center(
                                      child: TextButton(
                                        onPressed: () {
                                          context.pushNamedAndRemoveUntil(
                                            Routes.navBar,
                                            predicate: (route) => false,
                                          );
                                        },
                                        child: Text(
                                          context.tr.back_to_home,
                                          style: CustomTextStyle.kTextStyleF14
                                              .copyWith(
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.primary,
                                              ),
                                        ),
                                      ),
                                    ),
                                  hGap35,
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      // if (showTechnicianPopup)
                      //   TechnicianPopupWidget(
                      //     onClose: () {
                      //       setState(() {
                      //         showTechnicianPopup = false;
                      //       });
                      //       context.pop(true);
                      //     },
                      //     onConfirm: () {
                      //       setState(() {
                      //         showTechnicianPopup = false;
                      //       });
                      //     },
                      //                 ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _refreshOrderDetails(BuildContext context) {
    final id = orderId;
    if (id == null) return;
    // Called directly, not through _loadOrderDetails, so _lastLoadedOrderId
    // is left untouched — resetting it would make the Builder's own
    // dedup-guarded auto-load fire again on the next rebuild too, fetching
    // the same order details twice in a row.
    OrderDetailsCubit.get(context).getOrderDetails(id);
  }

  Widget _buildPriceDecisionSection(
    BuildContext context,
    OrderDetailsData orderData,
  ) {
    final totalPrice = num.tryParse(orderData.details?.totalPrice ?? '');
    final priceLabel = totalPrice != null
        ? '${context.tr.total_service_cost}: ${context.tr.riyal(totalPrice)}'
        : null;

    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: AppColors.primaryBlue.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: AppColors.primaryBlue.withValues(alpha: 0.2),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.tr.technicianSetThePrice,
              style: CustomTextStyle.kTextStyleF14.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.primaryBlue,
              ),
            ),
            if (priceLabel != null) ...[
              hGap10,
              Text(
                priceLabel,
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            hGap15,
            Row(
              children: [
                if (orderData.canAcceptPrice == true)
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.success,
                      ),
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (_) => AcceptPriceDialog(
                            orderId: orderData.id ?? orderId!,
                            priceLabel: priceLabel,
                            onDecided: () => _refreshOrderDetails(context),
                          ),
                        );
                      },
                      child: Text(context.tr.acceptPrice),
                    ),
                  ),
                if (orderData.canAcceptPrice == true &&
                    orderData.canRejectPrice == true)
                  SizedBox(width: 10.w),
                if (orderData.canRejectPrice == true)
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.error,
                      ),
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (_) => RejectPriceDialog(
                            orderId: orderData.id ?? orderId!,
                            onDecided: () => _refreshOrderDetails(context),
                          ),
                        );
                      },
                      child: Text(context.tr.rejectPrice),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _getLocalizedServiceName(BuildContext context, Service service) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return isArabic
        ? (service.nameAr ?? service.nameEn ?? '')
        : (service.nameEn ?? service.nameAr ?? '');
  }

  String _getLocalizedAdditionalServiceName(
    BuildContext context,
    OrderDetailsAdditionalService service,
  ) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return isArabic
        ? (service.nameAr ?? service.nameEn ?? '')
        : (service.nameEn ?? service.nameAr ?? '');
  }

  List<Widget> _buildTechnicianDetails(
    BuildContext context,
    Technician technician,
  ) {
    return [
      hGap20,
      Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: AppColors.grey.shade100,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  context.tr.technicianDetails,
                  style: CustomTextStyle.kTextStyleF12.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (technician.phone != null && technician.phone!.isNotEmpty)
                  GestureDetector(
                    onTap: () => IntentUtils.makePhoneCall(technician.phone!),
                    child: Container(
                      padding: EdgeInsets.all(6.r),
                      decoration: BoxDecoration(
                        color: AppColors.primaryBlue.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.phone_rounded,
                        size: 16.sp,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                  ),
              ],
            ),
            hGap10,
            if (technician.firstName != null || technician.lastName != null)
              Text(
                '${technician.firstName ?? ''} ${technician.lastName ?? ''}'
                    .trim(),
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            if (technician.phone != null && technician.phone!.isNotEmpty) ...[
              hGap5,
              Text(
                technician.phone!,
                style: CustomTextStyle.kTextStyleF12.copyWith(
                  color: AppColors.grey.shade600,
                ),
              ),
            ],
          ],
        ),
      ),
    ];
  }

  List<Widget> _buildAdditionalServices(
    BuildContext context,
    List<OrderDetailsAdditionalService> additionalServices,
  ) {
    return [
      hGap20,
      Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: AppColors.grey.shade100,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.tr.additionalServices,
              style: CustomTextStyle.kTextStyleF12.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            hGap15,
            ...additionalServices.map((service) {
              final pivot = service.pivot;
              return Padding(
                padding: EdgeInsets.only(bottom: 12.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _getLocalizedAdditionalServiceName(context, service),
                      style: CustomTextStyle.kTextStyleF14.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (pivot != null) ...[
                      hGap5,
                      Row(
                        children: [
                          if (pivot.pricePerItem != null) ...[
                            Text(
                              context.tr.pricePerItem(pivot.pricePerItem!),
                              style: CustomTextStyle.kTextStyleF12.copyWith(
                                color: AppColors.grey.shade500,
                              ),
                            ),
                            wGap10,
                          ],
                          if (pivot.quantity != null)
                            Text(
                              context.tr.quantityLabel(pivot.quantity!),
                              style: CustomTextStyle.kTextStyleF12.copyWith(
                                color: AppColors.grey.shade500,
                              ),
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    ];
  }
}
