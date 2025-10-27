import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/helpers/location_provider.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/widgets/checkbox_item.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/booking/presentation/widgets/banking_details_section.dart';
import 'package:taskora/features/booking/presentation/widgets/booking_step_header.dart';
import 'package:taskora/features/booking/presentation/widgets/car_type_section.dart';
import 'package:taskora/features/booking/presentation/widgets/discount_container.dart';
import 'package:taskora/features/booking/presentation/widgets/payment_details_section.dart';
import 'package:taskora/features/booking/presentation/widgets/request_schdule_section.dart';
import 'package:taskora/features/main/orders/presentation/cubits/create_order_cubit.dart';
import 'package:taskora/generated/assets.dart';

class FirstStepBookingView extends StatefulWidget {
  const FirstStepBookingView({super.key});

  @override
  State<FirstStepBookingView> createState() => _FirstStepBookingViewState();
}

class _FirstStepBookingViewState extends State<FirstStepBookingView> {
  bool requestScheduleActive = false;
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
    // Get booking arguments if available
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    if (args != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final cubit = CreateOrderCubit.get(context);

        // Set service_id
        if (args['service_id'] != null) {
          cubit.setServiceId(args['service_id'] as int);
        }

        // Set item_number (quantity)
        if (args['item_number'] != null) {
          cubit.setItemNumber(args['item_number'].toString());
        }

        // Set nearest branch id
        if (args['branch_id'] != null) {
          cubit.setNearestBranchId(args['branch_id'] as int);
        }

        // Set default type to pre-priced
        if (selectedType == null) {
          selectedType = 'pre-priced';
          cubit.setType('pre-priced');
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
                    hGap35,
                    const BankingDetailsSection(),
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
                    ),
                    hGap35,
                    Row(
                      children: [
                        TextButton(
                          onPressed: () {},
                          child: Text(context.tr.cancel),
                        ),
                        const Spacer(),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              final cubit = CreateOrderCubit.get(context);

                              // Validate all required fields before proceeding
                              if (cubit.serviceId == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Service not selected'),
                                  ),
                                );
                                return;
                              }

                              if (selectedPaymentMethod == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Please select a payment method',
                                    ),
                                  ),
                                );
                                return;
                              }

                              // Navigate to next step
                              context.pushNamed(Routes.secondStepBooking);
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
