import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/auth/shared/widgets/auth_layout.dart';
import 'package:taskora/features/pages/presentation/cubits/privacy_policy_cubit.dart';

/// Bottom sheet showing the full privacy policy during registration.
///
/// Resolves to `true` when the user taps "I've read and agree".
class PrivacyPolicySheet extends StatelessWidget {
  const PrivacyPolicySheet._();

  static Future<bool?> show(BuildContext context) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider(
        create: (_) => di<PrivacyPolicyCubit>()..getPrivacyPolicy(),
        child: const PrivacyPolicySheet._(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return DecoratedBox(
          decoration: const BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Column(
            children: [
              const _SheetHeader(),
              const Divider(height: 1, color: AppColors.textBlack6),
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.fromLTRB(
                    Dimensions.p16,
                    Dimensions.p16,
                    Dimensions.p16,
                    Dimensions.p34,
                  ),
                  child: const _PolicyContent(),
                ),
              ),
              _SheetFooter(
                onAgree: () => Navigator.of(context).pop(true),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SheetHeader extends StatelessWidget {
  const _SheetHeader();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        Dimensions.p16,
        10,
        8,
        Dimensions.p16,
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.lightGrey,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          hGap15,
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.shield_outlined,
                  color: AppColors.primaryBlue,
                ),
              ),
              wGap10,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.tr.privacyPolicy,
                      style: CustomTextStyle.kTextStyleF18.copyWith(
                        color: AppColors.textBlack,
                        fontWeight: Dimensions.w700Bold,
                      ),
                    ),
                    hGap5,
                    Text(
                      context.tr.privacyPolicySheetSubtitle,
                      style: CustomTextStyle.kTextStyleF12.copyWith(
                        color: AppColors.darkGrey,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close_rounded),
                color: AppColors.charcoal,
                tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PolicyContent extends StatelessWidget {
  const _PolicyContent();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PrivacyPolicyCubit, PrivacyPolicyState>(
      builder: (context, state) {
        if (state is PrivacyPolicyInitial || state is PrivacyPolicyLoading) {
          return const Padding(
            padding: EdgeInsets.only(top: 60),
            child: Center(
              child: CircularProgressIndicator(color: AppColors.primaryBlue),
            ),
          );
        }

        String? description;
        if (state is PrivacyPolicyLoaded) {
          final isArabic = Localizations.localeOf(context).languageCode == 'ar';
          description = isArabic
              ? state.privacyPolicyData.descriptionAr
              : state.privacyPolicyData.descriptionEn;
        }
        // Fall back to the bundled policy if the API fails or returns nothing.
        if (description == null || description.trim().isEmpty) {
          description = context.tr.privacy_policy_description;
        }

        final textStyle = CustomTextStyle.kTextStyleF14.copyWith(
          color: AppColors.darkCharcoal,
          height: 1.7,
        );

        // The dashboard may return rich text (HTML) or plain text.
        final isHtml = RegExp('<[a-zA-Z][^>]*>').hasMatch(description);
        if (!isHtml) {
          return Text(description, style: textStyle);
        }

        return Html(
          data: description,
          style: {
            'body': Style(
              margin: Margins.zero,
              padding: HtmlPaddings.zero,
              color: textStyle.color,
              fontSize: FontSize(textStyle.fontSize ?? 14),
              fontFamily: textStyle.fontFamily,
              lineHeight: const LineHeight(1.7),
            ),
          },
        );
      },
    );
  }
}

class _SheetFooter extends StatelessWidget {
  const _SheetFooter({required this.onAgree});

  final VoidCallback onAgree;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        Dimensions.p16,
        12,
        Dimensions.p16,
        12 + MediaQuery.of(context).padding.bottom,
      ),
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.textBlack6,
            blurRadius: 16,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: BlocBuilder<PrivacyPolicyCubit, PrivacyPolicyState>(
        builder: (context, state) {
          final isLoading =
              state is PrivacyPolicyInitial || state is PrivacyPolicyLoading;
          return AuthSubmitButton(
            label: context.tr.privacyPolicyAgreeButton,
            // Don't let users agree to a policy they haven't seen yet.
            isActive: !isLoading,
            isLoading: false,
            onPressed: onAgree,
          );
        },
      ),
    );
  }
}
