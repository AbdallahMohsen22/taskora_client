import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/widgets/custom_form_field.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/booking/presentation/cubits/review_order_cubit.dart';
import 'package:taskora/features/booking/presentation/cubits/review_order_state.dart';
import 'package:taskora/features/booking/presentation/widgets/rating_item.dart';
import 'package:taskora/features/booking/presentation/widgets/thanks_for_your_time_dialog.dart';
import 'package:taskora/generated/assets.dart';
import 'package:taskora/generated/l10n.dart';
import 'package:toastification/toastification.dart';

class HelpUsImproveOurServicesDialog extends StatefulWidget {
  const HelpUsImproveOurServicesDialog({
    required this.orderId,
    super.key,
  });

  final int orderId;

  @override
  State<HelpUsImproveOurServicesDialog> createState() =>
      _HelpUsImproveOurServicesDialogState();
}

class _HelpUsImproveOurServicesDialogState
    extends State<HelpUsImproveOurServicesDialog> {
  late List<int> ratings;
  final TextEditingController _reviewController = TextEditingController();

  @override
  void initState() {
    super.initState();
    ratings = List.filled(5, 0);
  }

  @override
  void dispose() {
    _reviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ratingTitles = [
      context.tr.service_quality,
      context.tr.commitment_to_deadlines,
      context.tr.ease_of_communication,
      context.tr.price_quality_ratio,
      context.tr.overall_experience,
    ];
    final screenHeight = ScreenUtil().screenHeight;

    final overall = ratings.reduce((a, b) => a + b) ~/ ratings.length;

    return BlocProvider(
      create: (context) => ReviewOrderCubit(),
      child: BlocListener<ReviewOrderCubit, ReviewOrderState>(
        listener: (context, state) {
          if (state is ReviewOrderSuccess) {
            Navigator.of(context).pop();
            showDialog(
              context: context,
              builder: (context) => const ThanksForYourTimeDialog(),
            );
          } else if (state is ReviewOrderError) {

            context.defaultSnackBar(
              title: S.of(context).common_error,
              description: state.message,
              type: ToastificationType.error,
            );
          }
        },
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Dialog(
              insetPadding: EdgeInsets.symmetric(
                horizontal: 10.w,
                vertical: screenHeight / 7,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16.r),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Text(
                            context.tr.help_us_develop_our_services,
                            style: CustomTextStyle.kTextStyleF16.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          wGap25,
                          Text(
                            overall.toString(),
                            style: CustomTextStyle.kTextStyleF16.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          wGap5,
                          SvgPicture.asset(Assets.svgsActiveStar),
                        ],
                      ),
                      hGap25,
                      ...List.generate(
                        ratingTitles.length,
                        (index) => Padding(
                          padding: EdgeInsets.only(top: 10.h),
                          child: RatingItem(
                            title: ratingTitles[index],
                            onRatingUpdate: (value) {
                              setState(() {
                                ratings[index] = value;
                              });
                            },
                          ),
                        ),
                      ),
                      hGap25,
                      CustomFormField(
                        hint: context.tr.comment,
                        maxLines: 4,
                        keyboardType: TextInputType.multiline,
                        stream: const Stream.empty(),
                        controller: _reviewController,
                        onChanged: (value) {},
                      ),
                      hGap25,
                      Row(
                        children: [
                          Expanded(
                            child:
                                BlocBuilder<ReviewOrderCubit, ReviewOrderState>(
                                  builder: (context, state) {
                                    return ElevatedButton(
                                      onPressed: state is ReviewOrderLoading
                                          ? null
                                          : () {
                                              final cubit = context
                                                  .read<ReviewOrderCubit>();
                                              cubit.reviewOrder(
                                                orderId: widget.orderId,
                                                serviceQualityRating:
                                                    ratings[0],
                                                punctualityRating: ratings[1],
                                                easyOfDealingRating: ratings[2],
                                                priceVsQualityRating:
                                                    ratings[3],
                                                generalRating: ratings[4],
                                                review: _reviewController.text
                                                    .trim(),
                                              );
                                            },
                                      child: state is ReviewOrderLoading
                                          ? const CircularProgressIndicator()
                                          : Text(context.tr.submit),
                                    );
                                  },
                                ),
                          ),
                          wGap10,
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                side: BorderSide(
                                  color: AppColors.grey.shade200,
                                ),
                                backgroundColor: WidgetStateColor.resolveWith(
                                  (states) => AppColors.grey.shade50,
                                ),
                                foregroundColor: WidgetStateColor.resolveWith(
                                  (states) => AppColors.grey,
                                ),
                              ),
                              onPressed: () {
                                context.pushNamedAndRemoveUntil(
                                  Routes.navBar,
                                  predicate: (route) => false,
                                );
                              },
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
          ),
        ),
      ),
    );
  }
}
