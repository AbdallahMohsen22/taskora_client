import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/features/booking/data/models/booking_data.dart';
import 'package:taskora/features/booking/presentation/cubits/branches_cubit.dart';
import 'package:taskora/features/booking/presentation/cubits/branches_state.dart';
import 'package:taskora/features/booking/presentation/widgets/booking_step_header.dart';
import 'package:taskora/features/booking/presentation/widgets/branches_map_widget.dart';
import 'package:taskora/features/main/orders/presentation/cubits/create_order_cubit.dart';
import 'package:taskora/features/main/orders/presentation/cubits/create_order_state.dart';
import 'package:taskora/generated/l10n.dart';
import 'package:toastification/toastification.dart';

class SecondStepBookingView extends StatelessWidget {
  const SecondStepBookingView({super.key});

  @override
  Widget build(BuildContext context) {
    // Get booking data if available
    final bookingData =
        ModalRoute.of(context)?.settings.arguments as BookingData?;

    return BlocListener<CreateOrderCubit, CreateOrderState>(
      listener: (context, state) {
        state.when(
          initial: () {},
          loading: () {},
          success: (paymentUrl, orderId, message) {
            logI(
              'SecondStepBookingView: Order success - paymentUrl: $paymentUrl, orderId: $orderId',
            );
            if (paymentUrl != null) {
              logI('SecondStepBookingView: Navigating to PaymentWebView');
              // Navigate to payment web view
              context.pushNamed(
                Routes.paymentWebView,
                arguments: {
                  'paymentUrl': paymentUrl,
                  'onPaymentSuccess': () {
                    logI(
                      'SecondStepBookingView: Payment success, navigating to tracking',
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
                'SecondStepBookingView: No payment URL (cash payment), showing success and navigating to tracking',
              );
              // Show success message for cash payment
              context.defaultSnackBar(
                title: S.of(context).common_success,
                description: message,
                type: ToastificationType.success,
              );
              // Navigate directly to tracking order view for cash payments
              Future.delayed(const Duration(milliseconds: 500), () {
                Navigator.of(context).pushNamedAndRemoveUntil(
                  Routes.thirdStepBooking,
                  arguments: {'orderId': orderId},
                  (route) => false, // Remove all previous routes
                );
              });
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
        create: (context) => di<BranchesCubit>()..getBranches(),
        child: Scaffold(
          body: SafeArea(
            child: CustomScrollView(
              slivers: [
                CustomSliverAppBar(),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: Dimensions.p16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        BookingStepHeader(
                          currentStepTitle: context.tr.second_step,
                          title: context.tr.select_branch,
                          currentStep: 1,
                        ),
                        BranchesMapWidget(
                          onBranchSelected: (branch) {
                            // Can perform callbacks if necessary
                          },
                        ),
                        hGap30,
                        BlocBuilder<BranchesCubit, BranchesState>(
                          builder: (context, branchesState) {
                            final selectedBranchId =
                                branchesState is BranchesLoaded
                                ? branchesState.selectedBranchId
                                : null;
                            final isButtonActive = selectedBranchId != null;

                            return Row(
                              children: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: Text(context.tr.cancel),
                                ),
                                const Spacer(),
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: isButtonActive
                                        ? () {
                                            final cubit = CreateOrderCubit.get(
                                              context,
                                            );
                                            cubit.setNearestBranchId(
                                              selectedBranchId,
                                            );

                                            // Populate cubit with all booking data
                                            if (bookingData != null) {
                                              cubit
                                                ..setServiceId(
                                                  bookingData.serviceId,
                                                )
                                                ..setItemNumber(
                                                  bookingData.itemNumber,
                                                )
                                                ..setType(bookingData.type)
                                                ..setPaymentMethod(
                                                  bookingData.paymentMethod ??
                                                      'credit',
                                                )
                                                ..setIsScheduled(
                                                  bookingData.isScheduled ?? 0,
                                                )
                                                ..setStartDate(
                                                  bookingData.startDate,
                                                )
                                                ..setStartTime(
                                                  bookingData.startTime,
                                                )
                                                ..setOrderDetails(
                                                  bookingData.orderDetails,
                                                )
                                                ..setQuantity(
                                                  bookingData.quantity,
                                                )
                                                ..setDiscountValue(
                                                  bookingData.discountValue,
                                                );
                                            }

                                            logI(
                                              'SecondStepBookingView: Creating order with branch ID: $selectedBranchId',
                                            );
                                            // Create the order - BlocListener will handle navigation to PaymentWebView
                                            cubit.createOrder();
                                          }
                                        : null,
                                    child: Text(context.tr.complete_order),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                        hGap35,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
