import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/shared/widgets/custom_form_field.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/booking/presentation/cubits/price_decision_cubit.dart';
import 'package:taskora/features/booking/presentation/cubits/price_decision_state.dart';
import 'package:taskora/generated/l10n.dart';
import 'package:toastification/toastification.dart';

class RejectPriceDialog extends StatefulWidget {
  const RejectPriceDialog({
    required this.orderId,
    required this.onDecided,
    super.key,
  });

  final int orderId;

  /// Called once the rejection actually succeeds (order gets cancelled
  /// server-side) so the caller can refresh order details — the dialog
  /// closes itself before this fires.
  final VoidCallback onDecided;

  @override
  State<RejectPriceDialog> createState() => _RejectPriceDialogState();
}

class _RejectPriceDialogState extends State<RejectPriceDialog> {
  final _reasonController = TextEditingController();

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PriceDecisionCubit(),
      child: BlocListener<PriceDecisionCubit, PriceDecisionState>(
        listener: (context, state) {
          if (state is PriceRejectedSuccess) {
            Navigator.of(context).pop();
            context.defaultSnackBar(
              title: S.of(context).common_success,
              description: state.message,
              type: ToastificationType.success,
            );
            widget.onDecided();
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
                  context.tr.rejectPrice,
                  style: CustomTextStyle.kTextStyleF16.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.error,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  context.tr.rejectPriceWarning,
                  style: CustomTextStyle.kTextStyleF12.copyWith(
                    color: AppColors.grey,
                  ),
                ),
                SizedBox(height: 16.h),
                CustomFormField(
                  hint: context.tr.rejectPriceReasonHint,
                  maxLines: 3,
                  keyboardType: TextInputType.multiline,
                  stream: const Stream.empty(),
                  controller: _reasonController,
                  onChanged: (value) {},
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
                                    : () {
                                        final reason = _reasonController.text
                                            .trim();
                                        if (reason.isEmpty) {
                                          context.defaultSnackBar(
                                            title: S.of(context).common_error,
                                            description: context
                                                .tr
                                                .rejectPriceReasonRequired,
                                            type: ToastificationType.error,
                                          );
                                          return;
                                        }
                                        context
                                            .read<PriceDecisionCubit>()
                                            .rejectPrice(
                                              orderId: widget.orderId,
                                              reason: reason,
                                            );
                                      },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.error,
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
