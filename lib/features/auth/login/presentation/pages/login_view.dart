import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/extensions/theme_extensions.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/auth/login/presentation/cubits/login_cubit.dart';
import 'package:taskora/features/auth/login/presentation/cubits/login_state.dart';
import 'package:taskora/features/auth/login/presentation/widget/login_form.dart';
import 'package:taskora/generated/assets.dart';
import 'package:taskora/generated/l10n.dart';
import 'package:toastification/toastification.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  String _email = '';
  String _phone = '';
  LoginMethod _loginMethod = LoginMethod.email;
  bool _isFormValid = false;

  String get _loginIdentifier =>
      _loginMethod == LoginMethod.email ? _email : _phone;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<LoginCubit>(),
      child: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          state.when(
            initial: () {},
            loading: () {},
            success: (message) {
              /*context
                ..defaultSnackBar(
                  title: S.of(context).common_success,
                  description: context.localizeBackendMessage(message),
                  type: ToastificationType.success,
                )*/
              context.pushNamed(
                Routes.verifyAccount,
                arguments: {
                  'identifier': _loginIdentifier,
                  'type': _loginMethod.name,
                },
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
          final isLoading = state.maybeWhen(
            loading: () => true,
            orElse: () => false,
          );

          return Scaffold(
            resizeToAvoidBottomInset: true,
            body: GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: Stack(
                children: [
                  const _LoginBackground(),
                  SafeArea(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return SingleChildScrollView(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            Dimensions.p16,
                            Dimensions.p16,
                            Dimensions.p16,
                            Dimensions.p16,
                          ),
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              minHeight:
                                  constraints.maxHeight - Dimensions.p16 * 2,
                            ),
                            child: IntrinsicHeight(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  hGap30,
                                  const _LoginHeader(),
                                  hGap30,
                                  _LoginCard(
                                    child: LoginForm(
                                      onFormChanged:
                                          ({
                                            required LoginMethod method,
                                            required String email,
                                            required String phone,
                                            required bool isValid,
                                          }) {
                                            setState(() {
                                              _loginMethod = method;
                                              _email = email;
                                              _phone = phone;
                                              _isFormValid = isValid;
                                            });
                                          },
                                    ),
                                  ),
                                  const Spacer(),
                                  hGap25,
                                  _SubmitButton(
                                    isEnabled: _isFormValid && !isLoading,
                                    isActive: _isFormValid,
                                    isLoading: isLoading,
                                    onPressed: () {
                                      FocusScope.of(context).unfocus();
                                      context.read<LoginCubit>().login(
                                        email: _loginMethod == LoginMethod.email
                                            ? _email
                                            : null,
                                        phoneNumber:
                                            _loginMethod == LoginMethod.phone
                                            ? _phone
                                            : null,
                                      );
                                    },
                                  ),
                                  hGap10,
                                  _RegisterPrompt(
                                    onTap: () =>
                                        context.pushNamed(Routes.register),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Soft brand-tinted gradient with a decorative blob at the top.
class _LoginBackground extends StatelessWidget {
  const _LoginBackground();

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.easternBlueBackground, AppColors.white],
            stops: [0, 0.45],
          ),
        ),
        child: Stack(
          children: [
            PositionedDirectional(
              top: -80,
              end: -60,
              child: Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryBlue.withValues(alpha: 0.08),
                ),
              ),
            ),
            PositionedDirectional(
              top: 60,
              start: -50,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryBlue.withValues(alpha: 0.05),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LoginHeader extends StatelessWidget {
  const _LoginHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 96.w,
          height: 96.w,
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            color: AppColors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryBlue.withValues(alpha: 0.15),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ClipOval(
            child: Image.asset(Assets.imagesLogo, fit: BoxFit.contain),
          ),
        ),
        hGap20,
        Text(
          context.tr.loginWelcomeTitle,
          textAlign: TextAlign.center,
          style: CustomTextStyle.kTextStyleF24.copyWith(
            color: AppColors.textBlack,
            fontWeight: Dimensions.w700Bold,
          ),
        ),
        hGap8,
        Text(
          context.tr.loginWelcomeSubtitle,
          textAlign: TextAlign.center,
          style: CustomTextStyle.kTextStyleF14.copyWith(
            color: AppColors.darkGrey,
            fontWeight: Dimensions.w400Regular,
          ),
        ),
      ],
    );
  }
}

class _LoginCard extends StatelessWidget {
  const _LoginCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(Dimensions.p16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.textBlack5),
        boxShadow: const [
          BoxShadow(
            color: AppColors.textBlack6,
            blurRadius: 30,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _SubmitButton extends StatelessWidget {
  const _SubmitButton({
    required this.isEnabled,
    required this.isActive,
    required this.isLoading,
    required this.onPressed,
  });

  final bool isEnabled;
  final bool isActive;
  final bool isLoading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: AppColors.primaryBlue.withValues(alpha: 0.35),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ]
            : null,
      ),
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: AppColors.primaryBlue,
          disabledBackgroundColor: isLoading
              ? AppColors.primaryBlue
              : AppColors.grey.shade300,
          foregroundColor: AppColors.white,
          disabledForegroundColor: AppColors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      context.tr.sendActivationCode.toUpperCase(),
                      overflow: TextOverflow.ellipsis,
                      style: CustomTextStyle.kBtnTextStyle,
                    ),
                  ),
                  wGap8,
                  const Icon(Icons.arrow_forward_rounded, size: 20),
                ],
              ),
      ),
    );
  }
}

class _RegisterPrompt extends StatelessWidget {
  const _RegisterPrompt({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          context.tr.noAccount,
          style: CustomTextStyle.kTextStyleF13.copyWith(
            color: context.customColors.secondaryBlack.shade500,
            fontWeight: Dimensions.w400Regular,
          ),
        ),
        Flexible(
          child: TextButton(
            onPressed: onTap,
            child: Text(
              context.tr.createNewAccount,
              overflow: TextOverflow.ellipsis,
              style: CustomTextStyle.kTextStyleF13.copyWith(
                color: AppColors.primaryBlue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
