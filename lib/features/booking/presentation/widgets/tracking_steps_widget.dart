import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/features/booking/presentation/widgets/step_widget.dart';

class TrackingStepsWidget extends StatelessWidget {
  const TrackingStepsWidget({
    required this.currentStep,
    super.key,
  });

  final int currentStep;

  @override
  Widget build(BuildContext context) {
    final steps = [
      context.tr.confirm_order,
      context.tr.searching_technician,
      context.tr.technician_on_way,
    ];

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(
        steps.length * 2 - 1,
        (index) {
          if (index.isEven) {
            final stepIndex = index ~/ 2;
            return Expanded(
              child: buildStepWidget(
                context: context,
                stepIndex: stepIndex,
                title: steps[stepIndex],
                currentStep: currentStep,
              ),
            );
          } else {
            // The segment connecting step (index-1)/2 to the next one — lit
            // up once the earlier step is actually done, plain grey ahead
            // of progress, instead of a dotted line the whole way regardless
            // of how far along the order actually is.
            final segmentStep = (index - 1) ~/ 2;
            final isDone = currentStep > segmentStep;
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(top: 16.h),
                child: SizedBox(
                  height: 2.h,
                  width: double.infinity,
                  child: ColoredBox(
                    color: isDone
                        ? AppColors.primaryBlue
                        : AppColors.grey.shade300,
                  ),
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
