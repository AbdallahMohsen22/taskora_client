import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/helpers/location_provider.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/widgets/checkbox_item.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/booking/data/models/booking_data.dart';
import 'package:taskora/features/booking/presentation/widgets/booking_step_header.dart';
import 'package:taskora/features/booking/presentation/widgets/car_type_section.dart';
import 'package:taskora/features/booking/presentation/widgets/discount_container.dart';
import 'package:taskora/features/booking/presentation/widgets/payment_details_section.dart';
import 'package:taskora/features/booking/presentation/widgets/request_schdule_section.dart';
import 'package:taskora/features/main/orders/presentation/cubits/create_order_cubit.dart';
import 'package:taskora/generated/assets.dart';
import 'package:taskora/generated/l10n.dart';
import 'package:toastification/toastification.dart';

class FirstStepBookingView extends StatefulWidget {
  const FirstStepBookingView({super.key});

  @override
  State<FirstStepBookingView> createState() => _FirstStepBookingViewState();
}

class _FirstStepBookingViewState extends State<FirstStepBookingView> {
  bool requestScheduleActive = false;
  bool termsAccepted = false;
  String? selectedPaymentMethod;
  String? selectedType;
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();

  @override
  void dispose() {
    _dateController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Get booking data if available
    final bookingData =
        ModalRoute.of(context)?.settings.arguments as BookingData?;

    if (bookingData != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final cubit = CreateOrderCubit.get(context);

        // Set all available data from BookingData
        cubit.setServiceId(bookingData.serviceId);
        cubit.setItemNumber(bookingData.itemNumber);
        cubit.setType(bookingData.type);

        if (bookingData.nearestBranchId != null) {
          cubit.setNearestBranchId(bookingData.nearestBranchId!);
        }

        if (bookingData.paymentMethod != null) {
          cubit.setPaymentMethod(bookingData.paymentMethod!);
          selectedPaymentMethod = bookingData.paymentMethod;
        }

        if (bookingData.isScheduled != null) {
          cubit.setIsScheduled(bookingData.isScheduled!);
          requestScheduleActive = bookingData.isScheduled == 1;
        }

        if (bookingData.startDate != null) {
          cubit.setStartDate(bookingData.startDate!);
          _dateController.text = bookingData.startDate!;
        }

        if (bookingData.startTime != null) {
          cubit.setStartTime(bookingData.startTime!);
          _timeController.text = bookingData.startTime!;
        }

        if (bookingData.orderDetails != null) {
          cubit.setOrderDetails(bookingData.orderDetails!);
        }

        if (bookingData.quantity != null) {
          cubit.setQuantity(bookingData.quantity!);
        }

        if (bookingData.discountValue != null) {
          cubit.setDiscountValue(bookingData.discountValue!);
        }

        // Set default type if not already set
        if (selectedType == null) {
          selectedType = bookingData.type;
        }
      });
    }

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            CustomSliverAppBar(
              locationFuture: LocationProvider.getLocation(),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: Dimensions.p16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BookingStepHeader(
                      currentStepTitle: context.tr.first_step,
                      title: context.tr.complete_booking,
                      currentStep: 0,
                    ),
                    const CarTypeSection(),
                    hGap35,
                    PaymentDetailsSection(
                      onPaymentMethodSelected: (method) {
                        setState(() {
                          selectedPaymentMethod = method;
                        });
                        final cubit = CreateOrderCubit.get(context);
                        cubit.setPaymentMethod(method);
                      },
                    ),
                    //hGap35,
                    // const BankingDetailsSection(),
                    hGap35,
                    if (requestScheduleActive) ...[
                      RequestScheduleSection(
                        onDateSelected: (date) {
                          selectedDate = date;
                          _dateController.text = date.toString().split(' ')[0];
                          final cubit = CreateOrderCubit.get(context);
                          cubit.setStartDate(date.toString().split(' ')[0]);
                        },
                        onTimeSelected: (time) {
                          selectedTime = time;
                          final formattedTime =
                              '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
                          _timeController.text = formattedTime;
                          final cubit = CreateOrderCubit.get(context);
                          cubit.setStartTime(formattedTime);
                        },
                      ),
                      hGap35,
                    ],
                    const DiscountContainer(
                      leadingIcon: Assets.svgsRefresh,
                    ),
                    hGap15,
                    const DiscountContainer(
                      leadingIcon: Assets.svgsExplanationMark,
                    ),
                    hGap35,
                    CheckBoxItem(
                      title: context.tr.requestSchedule,
                      onChanged: (val) {
                        setState(() => requestScheduleActive = val);
                        final cubit = CreateOrderCubit.get(context);
                        cubit.setIsScheduled(val ? 1 : 0);
                      },
                    ),
                    CheckBoxItem(
                      title:
                          '${context.tr.i_agree_on}\t${context.tr.terms_and_conditions}',
                      onChanged: (val) {
                        setState(() => termsAccepted = val);
                      },
                    ),
                    hGap35,
                    Row(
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
                            onPressed: () {
                              final cubit = CreateOrderCubit.get(context);

                              // Validate terms and conditions acceptance
                              if (!termsAccepted) {
                                context.defaultSnackBar(
                                  title: S.of(context).common_error,
                                  description: context
                                      .tr
                                      .pleaseAcceptTheTermsAndConditions,
                                  type: ToastificationType.error,
                                );
                                return;
                              }

                              // Validate all required fields before proceeding
                              if (cubit.serviceId == null) {
                                context.defaultSnackBar(
                                  title: S.of(context).common_error,
                                  description: "Service not selected",
                                  type: ToastificationType.error,
                                );
                                return;
                              }

                              if (selectedPaymentMethod == null) {
                                context.defaultSnackBar(
                                  title: S.of(context).common_error,
                                  description: 'Please select a payment method',
                                  type: ToastificationType.error,
                                );
                                return;
                              }

                              // Create updated BookingData with current form data
                              final updatedBookingData =
                                  bookingData?.copyWith(
                                    paymentMethod: selectedPaymentMethod,
                                    isScheduled: requestScheduleActive ? 1 : 0,
                                    startDate: requestScheduleActive
                                        ? _dateController.text
                                        : null,
                                    startTime: requestScheduleActive
                                        ? _timeController.text
                                        : null,
                                  ) ??
                                  BookingData(
                                    serviceId: cubit.serviceId!,
                                    nearestBranchId: cubit.nearestBranchId,
                                    itemNumber: cubit.itemNumber!,
                                    type: cubit.type!,
                                    paymentMethod: selectedPaymentMethod,
                                    isScheduled: requestScheduleActive ? 1 : 0,
                                    startDate: requestScheduleActive
                                        ? _dateController.text
                                        : null,
                                    startTime: requestScheduleActive
                                        ? _timeController.text
                                        : null,
                                  );

                              // Navigate to next step with updated data
                              context.pushNamed(
                                Routes.secondStepBooking,
                                arguments: updatedBookingData,
                              );
                            },
                            child: Text(context.tr.next),
                          ),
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
      ),
    );
  }
}
