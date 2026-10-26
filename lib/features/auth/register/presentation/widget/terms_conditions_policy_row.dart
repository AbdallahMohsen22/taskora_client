import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/extensions/theme_extensions.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/auth/register/presentation/widget/privacy_policy_sheet.dart';

class TermsConditionsPolicyRow extends StatefulWidget {
  const TermsConditionsPolicyRow({
    required this.onTermsAccepted,
    super.key,
  });

  final Function(bool isAccepted) onTermsAccepted;

  @override
  State<TermsConditionsPolicyRow> createState() =>
      _TermsConditionsPolicyRowState();
}

class _TermsConditionsPolicyRowState extends State<TermsConditionsPolicyRow> {
  bool isChecked = false;
  late final TapGestureRecognizer _privacyPolicyRecognizer =
      TapGestureRecognizer()..onTap = _openPrivacyPolicy;

  @override
  void dispose() {
    _privacyPolicyRecognizer.dispose();
    super.dispose();
  }

  void _setChecked(bool value) {
    if (isChecked == value) return;
    setState(() {
      isChecked = value;
    });
    widget.onTermsAccepted(isChecked);
  }

  Future<void> _openPrivacyPolicy() async {
    FocusScope.of(context).unfocus();
    final agreed = await PrivacyPolicySheet.show(context);
    if (!mounted) return;
    if (agreed ?? false) _setChecked(true);
  }

  @override
  Widget build(BuildContext context) {
    final primary = context.customColors.primaryBlue;

    return Row(
      children: [
        Checkbox(
          value: isChecked,
          onChanged: (value) => _setChecked(value ?? false),
          activeColor: primary,
          checkColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          visualDensity: VisualDensity.compact,
        ),
        wGap5,
        Expanded(
          // Tapping the sentence toggles the checkbox; tapping the link
          // opens the full policy instead.
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _setChecked(!isChecked),
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: context.tr.iAgreeToThe,
                    style: CustomTextStyle.kTextStyleF13.copyWith(
                      color: context.customColors.secondaryBlack.shade300,
                    ),
                  ),
                  const TextSpan(text: ' '),
                  TextSpan(
                    text: context.tr.privacyPolicy,
                    recognizer: _privacyPolicyRecognizer,
                    mouseCursor: SystemMouseCursors.click,
                    style: CustomTextStyle.kTextStyleF13.copyWith(
                      color: primary,
                      fontWeight: Dimensions.w600SemiBold,
                      decoration: TextDecoration.underline,
                      decorationColor: primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
