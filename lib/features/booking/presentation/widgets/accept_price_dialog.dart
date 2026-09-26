import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/booking/presentation/cubits/price_decision_cubit.dart';
import 'package:taskora/features/booking/presentation/cubits/price_decision_state.dart';
import 'package:taskora/features/packages/presentation/views/payment_web_view.dart';
import 'package:taskora/generated/l10n.dart';
import 'package:toastification/toastification.dart';

class AcceptPriceDialog extends StatefulWidget {
  const AcceptPriceDialog({
    required this.orderId,
    required this.onDecided,
    this.priceLabel,
    super.key,
  });

  final int orderId;
  final String? priceLabel;

  /// Called once the order is actually settled (payment completed for
  /// 'online', or immediately for 'cash') so the caller can refresh order
  /// details — the dialog closes itself before this fires.
  final VoidCallback onDecided;

  @override
  State<AcceptPriceDialog> createState() => _AcceptPriceDialogState();
}

class _AcceptPriceDialogState extends State<AcceptPriceDialog> {
  String _paymentMethod = 'online';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PriceDecisionCubit(),
      child: BlocListener<PriceDecisionCubit, PriceDecisionState>(
        listener: (context, state) {
          if (state is PriceAcceptedSuccess) {
            final paymentUrl = state.data?.paymentUrl;
            if (_paymentMethod == 'online' &&
                paymentUrl != null &&
                paymentUrl.isNotEmpty) {
              Navigator.of(context).pop();
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => PaymentWebView(
                    paymentUrl: paymentUrl,
                    onPaymentSuccess: () {
                      Navigator.of(context).pop();
                      widget.onDecided();
                    },
                  ),
                ),
              );
            } else {
              Navigator.of(context).pop();
              context.defaultSnackBar(
                title: S.of(context).common_success,
                description: state.message,
                type: ToastificationType.success,
              );
              widget.onDecided();
            }
          } else if (state is PriceDecisionError) {
            context.defaultSnackBar(
              title: S.of(context).common_error,
              description: state.message,
              type: ToastificationType.error,
            );
          }
        },
        child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Padding(
            padding: EdgeInsets.all(16.r),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr.acceptPrice,
                  style: CustomTextStyle.kTextStyleF16.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryBlue,
                  ),
                ),
                if (widget.priceLabel != null) ...[
                  SizedBox(height: 8.h),
                  Text(
                    widget.priceLabel!,
                    style: CustomTextStyle.kTextStyleF14.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
                SizedBox(height: 16.h),
                Text(
                  context.tr.choose_payment_method,
                  style: CustomTextStyle.kTextStyleF12.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                RadioListTile<String>(
                  contentPadding: EdgeInsets.zero,
                  value: 'online',
                  groupValue: _paymentMethod,
                  onChanged: (value) =>
                      setState(() => _paymentMethod = value!),
                  title: Text(context.tr.pay_online),
                ),
                RadioListTile<String>(
                  contentPadding: EdgeInsets.zero,
                  value: 'cash',
                  groupValue: _paymentMethod,
                  onChanged: (value) =>
                      setState(() => _paymentMethod = value!),
                  title: Text(context.tr.cash),
                ),
                SizedBox(height: 16.h),
                Row(
                  children: [
                    Expanded(
                      child:
                          BlocBuilder<PriceDecisionCubit, PriceDecisionState>(
                            builder: (context, state) {
                              final isLoading = state is PriceDecisionLoading;
                              return ElevatedButton(
                                onPressed: isLoading
                                    ? null
                                    : () => context
                                          .read<PriceDecisionCubit>()
                                          .acceptPrice(
                                            orderId: widget.orderId,
                                            paymentMethod: _paymentMethod,
                                          ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.success,
                                ),
                                child: isLoading
                                    ? SizedBox(
                                        width: 18.w,
                                        height: 18.w,
                                        child: const CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: AppColors.white,
                                        ),
                                      )
                                    : Text(context.tr.common_ok),
                              );
                            },
                          ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          side: BorderSide(color: AppColors.grey.shade200),
                          backgroundColor: AppColors.grey.shade50,
                          foregroundColor: AppColors.grey,
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(context.tr.cancel),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
