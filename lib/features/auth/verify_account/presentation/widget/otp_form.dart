import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/extensions/theme_extensions.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';

class OtpForm extends StatelessWidget {
  const OtpForm({
    required this.onCodeChanged,
    this.onCompleted,
    super.key,
  });

  final ValueChanged<String> onCodeChanged;
  final ValueChanged<String>? onCompleted;

  @override
  Widget build(BuildContext context) {
    // Calculate a reasonable size for the OTP boxes based on screen width
    // On a 375 design width, we want about 45-50 width per box for 6 boxes
    final double boxWidth = 48.w;
    final double boxHeight = 55.h;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr.enterConfirmationCode,
          style: CustomTextStyle.kTextStyleF16.copyWith(
            color: context.customColors.secondaryBlack,
            fontWeight: Dimensions.w700Bold,
          ),
        ),
        hGap25,
        Pinput(
          length: 6,
          onChanged: onCodeChanged,
          onCompleted: onCompleted,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          defaultPinTheme: PinTheme(
            height: boxHeight,
            width: boxWidth,
            textStyle: CustomTextStyle.kPinTextStyle.copyWith(
              color: context.customColors.secondaryBlack.shade300,
            ),
            decoration: BoxDecoration(
              color: context.customColors.secondaryBlack.shade50,
              borderRadius: BorderRadius.all(Radius.circular(Dimensions.r12)),
              border: Border.all(
                color: context.customColors.secondaryBlack.shade300,
              ),
            ),
          ),
          focusedPinTheme: PinTheme(
            height: boxHeight,
            width: boxWidth,
            textStyle: CustomTextStyle.kPinTextStyle,
            decoration: BoxDecoration(
              color: context.customColors.secondaryBlack.shade50,
              borderRadius: BorderRadius.all(Radius.circular(Dimensions.r12)),
              border: Border.all(color: context.customColors.primaryBlue),
            ),
          ),
        ),
      ],
    );
  }
}
