import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/helpers/location_provider.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/booking/presentation/widgets/additional_info_widget.dart';
import 'package:taskora/features/booking/presentation/widgets/booking_step_header.dart';
import 'package:taskora/features/booking/presentation/widgets/help_us_improve_our_services_dialog.dart';
import 'package:taskora/features/booking/presentation/widgets/order_details_widget.dart';
import 'package:taskora/features/booking/presentation/widgets/total_service_container.dart';
import 'package:taskora/features/booking/presentation/widgets/tracking_order_status_container.dart';
import 'package:taskora/features/main/orders/presentation/cubits/create_order_cubit.dart';
import 'package:taskora/features/main/orders/presentation/cubits/create_order_state.dart';
import 'package:taskora/features/main/orders/presentation/cubits/order_details_cubit.dart';
import 'package:taskora/core/utils/logger.dart';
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
        if (orderIdFromArgs != null && this.orderId != orderIdFromArgs) {
          setState(() {
            this.orderId = orderIdFromArgs;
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

    // Remove hardcoded tracking step updates - will be set from order details
    // Future.delayed(const Duration(seconds: 4), () {
    //   if (mounted) {
    //     setState(() {
    //       currentTrackingStep = 1;
    //     });
    //   }
    // });
    // Future.delayed(const Duration(seconds: 10), () {
    //   if (mounted) {
    //     setState(() {
    //       currentTrackingStep = 2;
    //     });
    //   }
    // });
    // Future.delayed(const Duration(seconds: 14), () {
    //   if (mounted) {
    //     setState(() {
    //       currentTrackingStep = 3;
    //       showTechnicianPopup = true;
    //     });
    //   }
    // });
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   final cubit = CreateOrderCubit.get(context);
    //
    //   // Get booking data if available
    //   final bookingData =
    //       ModalRoute.of(context)?.settings.arguments as BookingData?;
    //
    //   if (bookingData != null) {
    //     // Ensure all required fields are set from BookingData
    //     cubit.setServiceId(bookingData.serviceId);
    //     cubit.setItemNumber(bookingData.itemNumber);
    //     cubit.setType(bookingData.type);
    //
    //     if (bookingData.nearestBranchId != null) {
    //       cubit.setNearestBranchId(bookingData.nearestBranchId!);
    //     }
    //
    //     if (bookingData.paymentMethod != null) {
    //       cubit.setPaymentMethod(bookingData.paymentMethod!);
    //     }
    //
    //     if (bookingData.isScheduled != null) {
    //       cubit.setIsScheduled(bookingData.isScheduled!);
    //     }
    //
    //     if (bookingData.startDate != null) {
    //       cubit.setStartDate(bookingData.startDate!);
    //     }
    //
    //     if (bookingData.startTime != null) {
    //       cubit.setStartTime(bookingData.startTime!);
    //     }
    //
    //     if (bookingData.orderDetails != null) {
    //       cubit.setOrderDetails(bookingData.orderDetails!);
    //     }
    //
    //     if (bookingData.quantity != null) {
    //       cubit.setQuantity(bookingData.quantity!);
    //     }
    //
    //     if (bookingData.discountValue != null) {
    //       cubit.setDiscountValue(bookingData.discountValue!);
    //     }
    //   }
    //
    //   // Validate that all required fields are set before creating order
    //   if (cubit.isFormValid) {
    //     cubit.createOrder();
    //   } else {
    //     // Show error if required fields are missing
    //     ScaffoldMessenger.of(context).showSnackBar(
    //       const SnackBar(
    //         content: Text('Missing required fields'),
    //         backgroundColor: AppColors.error,
    //       ),
    //     );
    //   }
    // });

    // Removed hardcoded tracking step updates - will be set from order details API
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

  /// Maps order status to tracking step
  /// Step 0: pending - Order confirmed, searching for technician
  /// Step 1: accepted - Best technician found
  /// Step 2: technician_inspected, price_set - Technician on way, waiting for price
  /// Step 3: completed - Service completed
  /// -1: cancelled - Order cancelled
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
                          CustomSliverAppBar(
                            locationFuture: LocationProvider.getLocation(),
                          ),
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

                                  // Don't show tracking container if order is cancelled
                                  if (currentTrackingStep != -1)
                                    TrackingOrderStatusContainer(
                                      currentTrackingStep: currentTrackingStep,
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
                                      return OrderDetailsWidget(
                                        location: customerLocation,
                                      );
                                    },
                                  ),

                                  hGap20,
                                  if (currentTrackingStep != 3 &&
                                      currentTrackingStep != -1)
                                    TextButton(
                                      onPressed: () {
                                        context.pushNamedAndRemoveUntil(
                                          Routes.navBar,
                                          predicate: (route) => false,
                                        );
                                      },
                                      child: Text(context.tr.cancel_order),
                                    ),

                                  // Show cancelled message if order is cancelled
                                  if (currentTrackingStep == -1)
                                    Container(
                                      padding: EdgeInsets.all(16.r),
                                      decoration: BoxDecoration(
                                        color: AppColors.error.withValues(
                                          alpha: 0.1,
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          10.r,
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.cancel_outlined,
                                            color: AppColors.error,
                                            size: 24.sp,
                                          ),
                                          SizedBox(width: 12.w),
                                          Expanded(
                                            child: Text(
                                              'Order Cancelled',
                                              style: CustomTextStyle
                                                  .kTextStyleF14
                                                  .copyWith(
                                                    color: AppColors.error,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                  if (currentTrackingStep == 3)
                                    BlocBuilder<
                                      OrderDetailsCubit,
                                      OrderDetailsState
                                    >(
                                      builder: (context, state) {
                                        if (state.isSuccess &&
                                            state.orderDetails?.details !=
                                                null) {
                                          final details =
                                              state.orderDetails!.details!;
                                          // Calculate service fee from added_value or use 0 if null
                                          final serviceFee =
                                              details.addedValue != null
                                              ? details.addedValue!
                                                    .toStringAsFixed(
                                                      2,
                                                    )
                                              : null;

                                          return TotalServiceContainer(
                                            paymentMethod:
                                                details.paymentMethod,
                                            subtotal: details.subTotalPrice,
                                            serviceFee: serviceFee,
                                            total: details.totalPrice,
                                          );
                                        }
                                        return const TotalServiceContainer();
                                      },
                                    ),
                                  hGap35,

                                  if (currentTrackingStep == 3)
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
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
                                                description:
                                                    'Order ID not available for review',
                                                type: ToastificationType.error,
                                              );
                                            }
                                          },
                                          child: Text(
                                            context.tr.service_review,
                                          ),
                                        ),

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
                                          child: Text(context.tr.back_to_home),
                                        ),
                                      ],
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
}
