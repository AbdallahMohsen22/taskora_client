import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/helpers/location_provider.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/booking/presentation/widgets/additional_info_widget.dart';
import 'package:taskora/features/booking/presentation/widgets/booking_step_header.dart';
import 'package:taskora/features/booking/presentation/widgets/help_us_improve_our_services_dialog.dart';
import 'package:taskora/features/booking/presentation/widgets/order_details_widget.dart';
import 'package:taskora/features/booking/presentation/widgets/total_service_container.dart';
import 'package:taskora/features/booking/presentation/widgets/tracking_order_status_container.dart';
import 'package:taskora/features/main/orders/presentation/cubits/create_order_cubit.dart';
import 'package:taskora/features/main/orders/presentation/cubits/create_order_state.dart';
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
        if (orderIdFromArgs != null) {
          setState(() {
            this.orderId = orderIdFromArgs;
          });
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
            if (orderId != null) {
              setState(() {
                this.orderId = orderId;
              });
            }
          },
          orElse: () {},
        );
      }
    });

    // // Create order when view loads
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

    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        setState(() {
          currentTrackingStep = 1;
        });
      }
    });
    Future.delayed(const Duration(seconds: 10), () {
      if (mounted) {
        setState(() {
          currentTrackingStep = 2;
        });
      }
    });
    Future.delayed(const Duration(seconds: 14), () {
      if (mounted) {
        setState(() {
          currentTrackingStep = 3;
          showTechnicianPopup = true;
        });
      }
    });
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
            if (orderId != null) {
              setState(() {
                this.orderId = orderId;
              });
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

                          TrackingOrderStatusContainer(
                            currentTrackingStep: currentTrackingStep,
                          ),
                          hGap20,

                          if (currentTrackingStep == 0)
                            const AdditionalInfoWidget()
                          else
                            const SizedBox(),
                          hGap20,

                          const OrderDetailsWidget(),

                          hGap20,
                          if (currentTrackingStep != 3)
                            TextButton(
                              onPressed: () {
                                context.pushNamedAndRemoveUntil(
                                  Routes.navBar,
                                  predicate: (route) => false,
                                );
                              },
                              child: Text(context.tr.cancel_order),
                            ),

                          if (currentTrackingStep == 3)
                            const TotalServiceContainer(),
                          hGap35,

                          if (currentTrackingStep == 3)
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextButton(
                                  style: const ButtonStyle(
                                    foregroundColor: WidgetStatePropertyAll(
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
                                        title: S.of(context).common_error,
                                        description:
                                            'Order ID not available for review',
                                        type: ToastificationType.error,
                                      );
                                    }
                                  },
                                  child: Text(context.tr.service_review),
                                ),

                                TextButton(
                                  style: const ButtonStyle(
                                    foregroundColor: WidgetStatePropertyAll(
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
              //   ),
            ],
          ),
        ),
      ),
    );
  }
}
