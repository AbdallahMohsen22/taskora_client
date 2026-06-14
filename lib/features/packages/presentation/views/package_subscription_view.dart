import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/packages/data/models/get_all_packages_response_model.dart';
import 'package:taskora/features/packages/data/models/subscripe_packages_request_body.dart';
import 'package:taskora/features/packages/presentation/cubits/subscription_cubit.dart';
import 'package:taskora/features/packages/presentation/cubits/subscription_state.dart';
import 'package:taskora/features/packages/presentation/views/package_subscription_arguments.dart';
import 'package:taskora/features/packages/presentation/views/payment_web_view.dart';
import 'package:taskora/generated/l10n.dart';
import 'package:toastification/toastification.dart';

class PackageSubscriptionView extends StatefulWidget {
  const PackageSubscriptionView({
    required this.packageSubscription,
    super.key,
  });

  final PackageSubscription packageSubscription;

  @override
  State<PackageSubscriptionView> createState() =>
      _PackageSubscriptionViewState();
}

class _PackageSubscriptionViewState extends State<PackageSubscriptionView> {
  final Map<String, Map<String, SubscriptionDate>> _selectedDates = {};
  final Map<String, int> _selectedServiceCounts =
      {}; // serviceId -> selected count
  String _selectedPaymentMethod = 'credit';
  final List<String> _paymentMethods = ['credit'];

  @override
  void initState() {
    super.initState();
    _initializeDates();
  }

  void _initializeDates() {
    if (widget.packageSubscription.package.services != null) {
      for (final service in widget.packageSubscription.package.services!) {
        if (service.id != null) {
          final serviceId = service.id.toString();
          _selectedDates[serviceId] = {};
          _selectedServiceCounts[serviceId] = 1; // Default to 1 service
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Transform.flip(
            flipX: Directionality.of(context) == ui.TextDirection.ltr,
            child: SvgPicture.asset(
              'assets/svgs/navigate_back.svg',
              width: 45.w,
              height: 45.h,
            ),
          ),
        ),
        title: Text(
          S.of(context).subscribeToPackage,
          style: CustomTextStyle.kTextStyleF16.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.primaryBlue,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocListener<SubscriptionCubit, SubscriptionState>(
        listener: (context, state) {
          state.when(
            initial: () {},
            loading: () {
              // Show loading dialog
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (context) => const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryBlue,
                  ),
                ),
              );
            },
            success: (response) {
              // Hide loading dialog
              Navigator.of(context).pop();

              // Navigate to payment web view
              if (response.data?.paymentUrl != null) {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => PaymentWebView(
                      paymentUrl: response.data!.paymentUrl,
                    ),
                  ),
                );
              } else {
                context.defaultSnackBar(
                  title: S.of(context).common_error,
                  description: 'Payment URL not found, please try again.',
                  type: ToastificationType.error,
                );
              }
            },
            error: (message) {
              // Hide loading dialog
              Navigator.of(context).pop();
              context.defaultSnackBar(
                title: S.of(context).common_error,
                description: message,
                type: ToastificationType.error,
              );
            },
          );
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPackageInfo(),
              hGap30,
              _buildServicesSection(),
              hGap30,
              _buildPaymentMethodSection(),
              hGap40,
              _buildSubscribeButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPackageInfo() {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.grey.shade100,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.primaryBlue),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _getLocalizedTitle(),
            style: CustomTextStyle.kTextStyleF18.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.primaryBlue,
            ),
          ),
          hGap10,
          if (widget.packageSubscription.package.price != null) ...[
            Text(
              "SAR ${widget.packageSubscription.package.price}",
              style: CustomTextStyle.kTextStyleF16.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.successGreen,
              ),
            ),
            hGap10,
          ],
          Text(
            _getLocalizedDescription(),
            style: CustomTextStyle.kTextStyleF14.copyWith(
              color: AppColors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServicesSection() {
    if (widget.packageSubscription.package.services == null ||
        widget.packageSubscription.package.services!.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).selectServiceDates,
          style: CustomTextStyle.kTextStyleF16.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.primaryBlue,
          ),
        ),
        hGap15,
        ...widget.packageSubscription.package.services!.map(
          _buildServiceCard,
        ),
      ],
    );
  }

  Widget _buildServiceCard(ServiceItem service) {
    final serviceId = service.id.toString();
    final serviceDates = _selectedDates[serviceId] ?? {};
    final executionLimit = service.pivot?.serviceExecutionLimit ?? 1;
    final selectedCount = _selectedServiceCounts[serviceId] ?? 1;

    return Container(
      margin: EdgeInsets.only(bottom: 20.r),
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
          // Service Header
          Row(
            children: [
              Expanded(
                child: Text(
                  _getLocalizedServiceName(service),
                  style: CustomTextStyle.kTextStyleF16.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryBlue,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.r, vertical: 4.r),
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  'Max: $executionLimit',
                  style: CustomTextStyle.kTextStyleF12.copyWith(
                    color: AppColors.primaryBlue,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          hGap15,

          // Service Count Selector
          Text(
            S.of(context).howManyTimesDoYouWantThisService,
            style: CustomTextStyle.kTextStyleF14.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.grey.shade700,
            ),
          ),
          hGap10,
          Row(
            children: [
              _buildCountButton(
                serviceId,
                selectedCount - 1,
                Icons.remove,
                selectedCount > 1,
              ),
              wGap15,
              Container(
                width: 50.w,
                height: 40.h,
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Center(
                  child: Text(
                    selectedCount.toString(),
                    style: CustomTextStyle.kTextStyleF16.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
              wGap15,
              _buildCountButton(
                serviceId,
                selectedCount + 1,
                Icons.add,
                selectedCount < executionLimit,
              ),
            ],
          ),
          hGap20,

          // Date/Time Selection for Selected Count
          Text(
            S.of(context).selectDatesAndTimes,
            style: CustomTextStyle.kTextStyleF14.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.grey.shade700,
            ),
          ),
          hGap15,
          ...List.generate(selectedCount, (index) {
            final executionKey = index.toString();
            return Padding(
              padding: EdgeInsets.only(bottom: 15.r),
              child: Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: AppColors.grey.shade50,
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(color: AppColors.grey.shade200),
                ),
                child: Column(
                  children: [
                    Text(
                      '${S.of(context).servicesIncluded} ${index + 1}',
                      style: CustomTextStyle.kTextStyleF12.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                    hGap10,
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => _selectDate(serviceId, executionKey),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.r,
                                vertical: 10.r,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(8.r),
                                border: Border.all(
                                  color: AppColors.grey.shade300,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.calendar_today,
                                    size: 16.r,
                                    color: AppColors.primaryBlue,
                                  ),
                                  wGap8,
                                  Expanded(
                                    child: Text(
                                      serviceDates.containsKey(executionKey) &&
                                              serviceDates[executionKey]!
                                                  .date
                                                  .isNotEmpty
                                          ? serviceDates[executionKey]!.date
                                          : S.of(context).selectDate,
                                      style: CustomTextStyle.kTextStyleF12
                                          .copyWith(
                                            color:
                                                serviceDates.containsKey(
                                                      executionKey,
                                                    ) &&
                                                    serviceDates[executionKey]!
                                                        .date
                                                        .isNotEmpty
                                                ? AppColors.primaryBlue
                                                : AppColors.grey.shade600,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        wGap10,
                        Expanded(
                          child: GestureDetector(
                            onTap: () => _selectTime(serviceId, executionKey),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.r,
                                vertical: 10.r,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(8.r),
                                border: Border.all(
                                  color: AppColors.grey.shade300,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.access_time,
                                    size: 16.r,
                                    color: AppColors.primaryBlue,
                                  ),
                                  wGap8,
                                  Expanded(
                                    child: Text(
                                      serviceDates.containsKey(executionKey) &&
                                              serviceDates[executionKey]!
                                                  .time
                                                  .isNotEmpty
                                          ? serviceDates[executionKey]!.time
                                          : S.of(context).selectTime,
                                      style: CustomTextStyle.kTextStyleF12
                                          .copyWith(
                                            color:
                                                serviceDates.containsKey(
                                                      executionKey,
                                                    ) &&
                                                    serviceDates[executionKey]!
                                                        .time
                                                        .isNotEmpty
                                                ? AppColors.primaryBlue
                                                : AppColors.grey.shade600,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildCountButton(
    String serviceId,
    int newCount,
    IconData icon,
    bool enabled,
  ) {
    return GestureDetector(
      onTap: enabled ? () => _updateServiceCount(serviceId, newCount) : null,
      child: Container(
        width: 40.w,
        height: 40.h,
        decoration: BoxDecoration(
          color: enabled ? AppColors.primaryBlue : AppColors.grey.shade300,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Icon(
          icon,
          color: enabled ? AppColors.white : AppColors.grey.shade500,
          size: 20.r,
        ),
      ),
    );
  }

  void _updateServiceCount(String serviceId, int newCount) {
    setState(() {
      _selectedServiceCounts[serviceId] = newCount;

      // Clean up dates for removed services
      final serviceDates = _selectedDates[serviceId] ?? {};
      final keysToRemove = <String>[];

      for (final key in serviceDates.keys) {
        final index = int.tryParse(key) ?? -1;
        if (index >= newCount) {
          keysToRemove.add(key);
        }
      }

      for (final key in keysToRemove) {
        serviceDates.remove(key);
      }

      _selectedDates[serviceId] = serviceDates;
    });
  }

  Widget _buildPaymentMethodSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).payment_method,
          style: CustomTextStyle.kTextStyleF16.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.primaryBlue,
          ),
        ),
        hGap15,
        ..._paymentMethods.map(
          (method) => RadioListTile<String>(
            title: Text(_getPaymentMethodName(method)),
            value: method,
            groupValue: _selectedPaymentMethod,
            onChanged: (value) {
              setState(() {
                _selectedPaymentMethod = value!;
              });
            },
            activeColor: AppColors.primaryBlue,
          ),
        ),
      ],
    );
  }

  Widget _buildSubscribeButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _canSubscribe() ? _subscribeToPackage : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryBlue,
          padding: EdgeInsets.symmetric(vertical: 16.r),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
        child: Text(
          context.tr.subscribe,
          style: CustomTextStyle.kTextStyleF16.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.white,
          ),
        ),
      ),
    );
  }

  String _getLocalizedTitle() {
    return Intl.getCurrentLocale() == "en"
        ? widget.packageSubscription.package.titleEn ?? 'Unknown Package'
        : widget.packageSubscription.package.titleAr ?? 'Unknown Package';
  }

  String _getLocalizedDescription() {
    return Intl.getCurrentLocale() == "en"
        ? widget.packageSubscription.package.descriptionEn ??
              'Package description'
        : widget.packageSubscription.package.descriptionAr ??
              'Package description';
  }

  String _getLocalizedServiceName(ServiceItem service) {
    return Intl.getCurrentLocale() == "en"
        ? service.nameEn ?? 'Unknown Service'
        : service.nameAr ?? 'Unknown Service';
  }

  String _getPaymentMethodName(String method) {
    switch (method) {
      case 'card':
        return 'Credit Card';
      case 'apple_pay':
        return 'Apple Pay';
      case 'mada':
        return 'Mada';
      default:
        return method;
    }
  }

  bool _canSubscribe() {
    if (widget.packageSubscription.package.services == null) return false;

    for (final service in widget.packageSubscription.package.services!) {
      final serviceId = service.id.toString();
      final serviceDates = _selectedDates[serviceId] ?? {};
      final selectedCount = _selectedServiceCounts[serviceId] ?? 1;

      // Check if we have all required dates for the selected count
      for (var i = 0; i < selectedCount; i++) {
        final executionKey = i.toString();
        if (!serviceDates.containsKey(executionKey) ||
            serviceDates[executionKey]!.date.isEmpty ||
            serviceDates[executionKey]!.time.isEmpty) {
          return false;
        }
      }
    }

    return true;
  }

  Future<void> _selectDate(String serviceId, String executionKey) async {
    final now = DateTime.now();
    final firstDate = now;
    final lastDate = now.add(const Duration(days: 365));

    final selectedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    if (selectedDate != null) {
      setState(() {
        final serviceDates = _selectedDates[serviceId] ?? {};

        serviceDates[executionKey] = SubscriptionDate(
          date: DateFormat('yyyy-MM-dd', 'en_US').format(selectedDate),
          time: serviceDates[executionKey]?.time ?? '',
        );

        _selectedDates[serviceId] = serviceDates;
      });
    }
  }

  Future<void> _selectTime(String serviceId, String executionKey) async {
    final selectedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (selectedTime != null) {
      setState(() {
        final serviceDates = _selectedDates[serviceId] ?? {};

        serviceDates[executionKey] = SubscriptionDate(
          date: serviceDates[executionKey]?.date ?? '',
          time:
              '${selectedTime.hour.toString().padLeft(2, '0')}:${selectedTime.minute.toString().padLeft(2, '0')}',
        );

        _selectedDates[serviceId] = serviceDates;
      });
    }
  }

  void _subscribeToPackage() {
    if (widget.packageSubscription.package.id == null) return;

    context.read<SubscriptionCubit>().subscribeToPackage(
      packageId: widget.packageSubscription.package.id!,
      dates: _selectedDates,
      paymentMethod: _selectedPaymentMethod,
    );
  }
}
