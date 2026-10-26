import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/extensions/theme_extensions.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/widgets/custom_button.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/auth/verify_account/presentation/cubits/resend_otp_cubit.dart';
import 'package:taskora/features/auth/verify_account/presentation/cubits/resend_otp_state.dart';
import 'package:taskora/features/auth/verify_account/presentation/cubits/verify_account_cubit.dart';
import 'package:taskora/features/auth/verify_account/presentation/cubits/verify_account_state.dart';
import 'package:taskora/features/auth/verify_account/presentation/widget/otp_form.dart';
import 'package:taskora/generated/l10n.dart';
import 'package:toastification/toastification.dart';

class VerifyAccountView extends StatefulWidget {
  const VerifyAccountView({
    required this.identifier,
    this.identifierType = 'phone',
    super.key,
  });

  final String identifier;
  final String identifierType;

  @override
  State<VerifyAccountView> createState() => _VerifyAccountViewState();
}

class _VerifyAccountViewState extends State<VerifyAccountView> {
  String _otp = "";

  /// Email logins receive the OTP by email, phone logins via WhatsApp.
  bool get _isEmail => widget.identifierType == 'email';

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ResendOtpCubit, ResendOtpState>(
      listener: (context, state) {
        state.when(
          initial: () {},
          loading: () {},
          success: (message) {
            context.defaultSnackBar(
              title: S.of(context).common_success,
              description: context.localizeBackendMessage(message),
              type: ToastificationType.success,
            );
          },
          error: (message) {
            context.defaultSnackBar(
              title: S.of(context).common_error,
              description: context.localizeBackendMessage(message),
              type: ToastificationType.error,
            );
          },
        );
      },
      builder: (context, state) {
        final isResending = state.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );

        return BlocListener<VerifyAccountCubit, VerifyAccountState>(
          listener: (context, vState) {
            vState.when(
              initial: () {},
              loading: () {},
              success: (message) {
                context
                  ..defaultSnackBar(
                    title: S.of(context).common_success,
                    description: context.localizeBackendMessage(message),
                    type: ToastificationType.success,
                  )
                  ..pushNamed(Routes.selectLocationView);
              },
              error: (message) {
                context.defaultSnackBar(
                  title: S.of(context).common_error,
                  description: context.localizeBackendMessage(message),
                  type: ToastificationType.error,
                );
              },
            );
          },
          child: Scaffold(
            resizeToAvoidBottomInset: true,
            body: GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: DecoratedBox(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [AppColors.easternBlueBackground, AppColors.white],
                    stops: [0, 0.4],
                  ),
                ),
                child: SafeArea(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        padding: const EdgeInsets.all(Dimensions.p16),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight:
                                constraints.maxHeight - Dimensions.p16 * 2,
                          ),
                          child: IntrinsicHeight(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                if (Navigator.of(context).canPop())
                                  Align(
                                    alignment: AlignmentDirectional.centerStart,
                                    child: _CircleBackButton(
                                      onTap: () =>
                                          Navigator.of(context).maybePop(),
                                    ),
                                  ),
                                hGap20,
                                _ChannelBadge(isEmail: _isEmail),
                                hGap20,
                                Text(
                                  context.tr.verifyAccount,
                                  textAlign: TextAlign.center,
                                  style: CustomTextStyle.kTextStyleF24.copyWith(
                                    color: AppColors.textBlack,
                                    fontWeight: Dimensions.w700Bold,
                                  ),
                                ),
                                hGap8,
                                Text(
                                  _isEmail
                                      ? context.tr.otpSentToEmailDescription
                                      : context.tr.otpSentToWhatsappDescription,
                                  textAlign: TextAlign.center,
                                  style: CustomTextStyle.kTextStyleF14.copyWith(
                                    color: AppColors.darkGrey,
                                    fontWeight: Dimensions.w400Regular,
                                  ),
                                ),
                                hGap10,
                                _IdentifierChip(
                                  identifier: widget.identifier,
                                  onEdit: Navigator.of(context).canPop()
                                      ? () => Navigator.of(context).maybePop()
                                      : null,
                                ),
                                hGap30,
                                OtpForm(
                                  onCodeChanged: (code) {
                                    setState(() {
                                      _otp = code;
                                    });
                                  },
                                  onCompleted: (code) {
                                    context
                                        .read<VerifyAccountCubit>()
                                        .verifyAccount(
                                          identifier: widget.identifier,
                                          identifierType: widget.identifierType,
                                          otp: code,
                                        );
                                  },
                                ),
                                hGap20,
                                Center(
                                  child: TextButton.icon(
                                    onPressed: isResending
                                        ? null
                                        : () {
                                            context
                                                .read<ResendOtpCubit>()
                                                .resendOtp(
                                                  identifier: widget.identifier,
                                                  identifierType:
                                                      widget.identifierType,
                                                );
                                          },
                                    icon: isResending
                                        ? const SizedBox(
                                            height: 16,
                                            width: 16,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                    AppColors.primaryBlue,
                                                  ),
                                            ),
                                          )
                                        : const Icon(
                                            Icons.refresh_rounded,
                                            size: 18,
                                            color: AppColors.primaryBlue,
                                          ),
                                    label: Text(
                                      context.tr.resendOtp,
                                      style: CustomTextStyle.kTextStyleF13
                                          .copyWith(
                                            color: AppColors.primaryBlue,
                                            fontWeight: Dimensions.w600SemiBold,
                                          ),
                                    ),
                                  ),
                                ),
                                hGap10,
                                _HelpNote(isEmail: _isEmail),
                                const Spacer(),
                                hGap25,
                                Builder(
                                  builder: (context) {
                                    final isLoading = context
                                        .select<VerifyAccountCubit, bool>(
                                          (c) => c.state.maybeWhen(
                                            loading: () => true,
                                            orElse: () => false,
                                          ),
                                        );

                                    final canVerify =
                                        _otp.length == 6 &&
                                        widget.identifier.isNotEmpty;

                                    return CustomBtn(
                                      condition: canVerify,
                                      isLoading: isLoading,
                                      label: context.tr.common_next,
                                      isUpperCase: true,
                                      onPressed: () {
                                        context
                                            .read<VerifyAccountCubit>()
                                            .verifyAccount(
                                              identifier: widget.identifier,
                                              identifierType:
                                                  widget.identifierType,
                                              otp: _otp,
                                            );
                                      },
                                    );
                                  },
                                ),
                                hGap10,
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      context.tr.alreadyHaveAccount,
                                      style: CustomTextStyle.kTextStyleF13
                                          .copyWith(
                                            color: context
                                                .customColors
                                                .secondaryBlack
                                                .shade500,
                                            fontWeight: Dimensions.w400Regular,
                                          ),
                                    ),
                                    TextButton(
                                      onPressed: () =>
                                          context.pushNamed(Routes.login),
                                      child: Text(
                                        context.tr.signIn,
                                        style: CustomTextStyle.kTextStyleF13
                                            .copyWith(
                                              color: AppColors.primaryBlue,
                                              fontWeight: FontWeight.bold,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CircleBackButton extends StatelessWidget {
  const _CircleBackButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      shape: const CircleBorder(side: BorderSide(color: AppColors.textBlack6)),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: const Padding(
          padding: EdgeInsets.all(10),
          child: Icon(Icons.arrow_back_ios_new_rounded, size: 18),
        ),
      ),
    );
  }
}

/// Large icon showing where the code was delivered (email or WhatsApp).
class _ChannelBadge extends StatelessWidget {
  const _ChannelBadge({required this.isEmail});

  final bool isEmail;

  @override
  Widget build(BuildContext context) {
    final accent = isEmail ? AppColors.primaryBlue : AppColors.mediumGreen;

    return Center(
      child: Container(
        width: 88.w,
        height: 88.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: accent.withValues(alpha: 0.1),
        ),
        alignment: Alignment.center,
        child: Container(
          width: 64.w,
          height: 64.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: accent,
            boxShadow: [
              BoxShadow(
                color: accent.withValues(alpha: 0.35),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: FaIcon(
            isEmail
                ? FontAwesomeIcons.solidEnvelope
                : FontAwesomeIcons.whatsapp,
            color: AppColors.white,
            size: 28.w,
          ),
        ),
      ),
    );
  }
}

class _IdentifierChip extends StatelessWidget {
  const _IdentifierChip({required this.identifier, this.onEdit});

  final String identifier;
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    if (identifier.isEmpty) return const SizedBox.shrink();

    return Center(
      child: Container(
        padding: const EdgeInsetsDirectional.fromSTEB(14, 6, 6, 6),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: AppColors.textBlack6),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                identifier,
                // Phone numbers and emails always read left-to-right.
                textDirection: TextDirection.ltr,
                overflow: TextOverflow.ellipsis,
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  color: AppColors.textBlack,
                  fontWeight: Dimensions.w600SemiBold,
                ),
              ),
            ),
            if (onEdit != null) ...[
              wGap8,
              Material(
                color: AppColors.primaryBlue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: onEdit,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    child: Text(
                      context.tr.edit,
                      style: CustomTextStyle.kTextStyleF12.copyWith(
                        color: AppColors.primaryBlue,
                        fontWeight: Dimensions.w600SemiBold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _HelpNote extends StatelessWidget {
  const _HelpNote({required this.isEmail});

  final bool isEmail;

  @override
  Widget build(BuildContext context) {
    final accent = isEmail ? AppColors.primaryBlue : AppColors.mediumGreen;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          FaIcon(
            isEmail
                ? FontAwesomeIcons.envelopeOpenText
                : FontAwesomeIcons.whatsapp,
            size: 16,
            color: accent,
          ),
          wGap10,
          Expanded(
            child: Text(
              isEmail
                  ? context.tr.didNotReceiveEmailCode
                  : context.tr.didNotReceiveTheCode,
              style: CustomTextStyle.kTextStyleF12.copyWith(
                color: AppColors.darkCharcoal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
