import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';
import 'package:taskora/core/extensions/theme_extensions.dart';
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
    final boxWidth = 48.w;
    final boxHeight = 56.h;
    final colors = context.customColors;

    final defaultPinTheme = PinTheme(
      height: boxHeight,
      width: boxWidth,
      textStyle: CustomTextStyle.kPinTextStyle.copyWith(
        color: colors.secondaryBlack,
      ),
      decoration: BoxDecoration(
        color: colors.secondaryBlack.shade50,
        borderRadius: BorderRadius.all(Radius.circular(Dimensions.r12)),
        border: Border.all(color: colors.secondaryBlack.shade100),
      ),
    );

    // OTP digits are always entered left-to-right, even in Arabic.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Pinput(
        length: 6,
        autofocus: true,
        onChanged: onCodeChanged,
        onCompleted: onCompleted,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        defaultPinTheme: defaultPinTheme,
        focusedPinTheme: defaultPinTheme.copyDecorationWith(
          color: colors.primaryBlue.withValues(alpha: 0.06),
          border: Border.all(color: colors.primaryBlue, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: colors.primaryBlue.withValues(alpha: 0.18),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        submittedPinTheme: defaultPinTheme.copyDecorationWith(
          color: colors.primaryBlue.withValues(alpha: 0.06),
          border: Border.all(color: colors.primaryBlue.withValues(alpha: 0.5)),
        ),
      ),
    );
  }
}
